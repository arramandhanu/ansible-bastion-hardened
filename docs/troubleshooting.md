# Troubleshooting

Common issues and how to fix them.

---

## Can't SSH to bastion

### Check 1: Is SSH running?

```bash
# From a working session or console
sudo systemctl status sshd
```

If stopped:
```bash
sudo systemctl start sshd
```

### Check 2: Firewall blocking you?

```bash
# UFW
sudo ufw status

# firewalld
sudo firewall-cmd --list-all
```

### Check 3: Fail2ban banned your IP?

```bash
sudo fail2ban-client status sshd
```

Unban if needed:
```bash
sudo fail2ban-client set sshd unbanip YOUR.IP.HERE
```

### Check 4: SSH key issues

Client-side check:
```bash
ssh -vvv user@bastion
```

Look for:
- "Permission denied (publickey)"
- "No matching key"

Server-side check:
```bash
sudo tail -50 /var/log/auth.log    # Debian
sudo tail -50 /var/log/secure       # RHEL
```

---

## User can't login

### Check they're in an allowed group

```bash
groups username
```

Should show `bastion-admins`, `bastion-users`, etc.

### Check their authorized_keys

```bash
sudo cat /home/username/.ssh/authorized_keys
```

Empty? Add their public key.

### Check permissions

```bash
ls -la /home/username/.ssh/
```

Should be:
- `.ssh/` directory: `700`
- `authorized_keys` file: `600`

Fix:
```bash
sudo chmod 700 /home/username/.ssh
sudo chmod 600 /home/username/.ssh/authorized_keys
sudo chown -R username:username /home/username/.ssh
```

---

## Sudo not working

### "user is not in the sudoers file"

User not in correct group:
```bash
sudo usermod -aG bastion-admins username
```

Or for limited sudo:
```bash
sudo usermod -aG bastion-users username
```

User needs to logout/login for group change.

### Password prompt when expecting passwordless

Check sudoers config:
```bash
sudo cat /etc/sudoers.d/bastion-admins
```

Should have `NOPASSWD` if passwordless is expected.

---

## Session not being recorded

### Check if recording is enabled

```bash
ls -la /var/log/bastion/sessions/
```

### Check profile script

```bash
cat /etc/profile.d/bastion-session.sh
```

### Check user's group

Recording only applies to users in configured groups.

---

## Ansible playbook fails

### "Permission denied"

Check SSH key:
```bash
ssh -i ~/.ssh/id_rsa admin@bastion
```

Check become works:
```bash
ansible bastion_hosts -i inventory/hosts.yml -m command -a "whoami" --become
```

### "Host key verification failed"

Accept the host key:
```bash
ssh-keyscan -H bastion.example.com >> ~/.ssh/known_hosts
```

Or set in ansible.cfg (less secure):
```ini
[defaults]
host_key_checking = False
```

### Syntax errors

Validate first:
```bash
ansible-playbook --syntax-check playbooks/site.yml
ansible-lint playbooks/
```

---

## Tools not installed

Re-run the tools role:
```bash
ansible-playbook -i inventory/hosts.yml playbooks/site.yml --tags tools
```

Check if specific tool is enabled in `group_vars/all.yml`.

---

## Disk full

Check usage:
```bash
df -h
ncdu /
```

Common culprits:
- `/var/log/` - rotate or archive old logs
- `/home/` - check user home directories
- `/tmp/` - clear temp files

Clean audit log archives:
```bash
sudo find /var/log/bastion/archive -mtime +90 -delete
```

---

## High CPU / memory

Check what's running:
```bash
htop
```

Check for runaway processes:
```bash
ps aux --sort=-%cpu | head -10
ps aux --sort=-%mem | head -10
```

---

## AIDE complaining

AIDE detected file changes. Review:

```bash
sudo aide --check
```

If changes are expected (you updated something), update baseline:

```bash
sudo aide --update
sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

---

## Still stuck?

1. Check logs: `/var/log/syslog`, `/var/log/auth.log`
2. Check journald: `journalctl -xe`
3. Enable debug for Ansible: `ansible-playbook -vvv ...`
4. Ask your team
