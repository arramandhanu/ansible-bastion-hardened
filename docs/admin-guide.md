# Admin Guide

Administration and configuration reference for bastion host operators.

---

## Adding Users

### Option 1: CLI (Interactive)

```bash
sudo bastion-cli user create
```

Follow the prompts. Done.

### Option 2: Ansible Playbook

Create a template:

```yaml
# templates/users/user-jane.yml
username: jane
full_name: "Jane Smith"
email: jane@company.com
groups:
  - bastion-users
ssh_public_keys:
  - "ssh-ed25519 AAAA... jane@laptop"
```

Run:
```bash
ansible-playbook -i inventory/hosts.yml playbooks/create-user.yml \
  -e "user_file=templates/users/user-jane.yml"
```

---

## Removing Users

```bash
sudo bastion-cli user delete jane
```

Or manually:
```bash
sudo userdel -r jane
```

---

## User Groups

| Group | What they can do |
|-------|-----------------|
| `bastion-admins` | Everything. Passwordless sudo. |
| `bastion-users` | Limited sudo (kubectl, helm, docker) |
| `bastion-auditors` | Read-only. No sudo. |
| `bastion-services` | Automation accounts. Full sudo. |

### Change a user's group

```bash
sudo usermod -aG bastion-admins jane
```

### Remove from group

```bash
sudo gpasswd -d jane bastion-admins
```

---

## Viewing Logs

### Command history
```bash
sudo tail -f /var/log/bastion/commands.log
```

### Session recordings
```bash
ls -la /var/log/bastion/sessions/
```

### Audit logs
```bash
sudo ausearch -k commands | head -100
```

### Failed logins
```bash
sudo journalctl -u sshd | grep -i failed
```

---

## Fail2ban

### Check banned IPs
```bash
sudo fail2ban-client status sshd
```

### Unban an IP
```bash
sudo fail2ban-client set sshd unbanip 1.2.3.4
```

---

## Firewall

### Debian/Ubuntu (UFW)
```bash
sudo ufw status
sudo ufw allow from 10.0.0.0/8 to any port 22
sudo ufw reload
```

### RHEL/CentOS (firewalld)
```bash
sudo firewall-cmd --list-all
sudo firewall-cmd --add-rich-rule='rule family=ipv4 source address=10.0.0.0/8 port port=22 protocol=tcp accept' --permanent
sudo firewall-cmd --reload
```

---

## Updating Tools

Re-run the devops_tools role:

```bash
ansible-playbook -i inventory/hosts.yml playbooks/site.yml --tags tools
```

---

## SSH Config Changes

Edit `/etc/ssh/sshd_config` or better, use Ansible:

```bash
# Modify inventory/group_vars/all.yml
vim inventory/group_vars/all.yml

# Apply changes
ansible-playbook -i inventory/hosts.yml playbooks/site.yml --tags ssh
```

Always test SSH before disconnecting!

---

## Backup Considerations

Back up regularly:
- `/etc/ssh/` - SSH configs and keys
- `/home/` - User directories and SSH keys
- `/var/log/bastion/` - Audit logs (if not shipping to central logging)

---

## Rotating SSH Host Keys

```bash
# Generate new keys
sudo ssh-keygen -t ed25519 -f /etc/ssh/ssh_host_ed25519_key -N ''
sudo ssh-keygen -t rsa -b 4096 -f /etc/ssh/ssh_host_rsa_key -N ''

# Restart SSH
sudo systemctl restart sshd
```

Notify users - their known_hosts will need updating.
