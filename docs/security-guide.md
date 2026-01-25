# Security Guide

Security best practices for operating and maintaining the bastion host.

---

## Authentication

### What's enforced

- SSH key-only authentication (passwords disabled)
- No direct root login
- Key-based access only
- Session idle timeout (5 minutes)

### Key recommendations

1. Use **Ed25519** keys (preferred) or RSA 4096-bit
2. **Never** share private keys between users
3. Use **ssh-agent** - don't leave keys on the bastion
4. Rotate keys annually

Generate a new key:
```bash
ssh-keygen -t ed25519 -C "your-email@company.com"
```

---

## Access Control

### Principle of least privilege

- Use `bastion-users` for most people
- Reserve `bastion-admins` for operators only
- Use `bastion-auditors` for compliance folks

### Regular access reviews

Monthly:
```bash
bastion-cli user list
```

Check:
- Users who left the company
- Users who changed roles
- Inactive accounts (no login in 90 days)

---

## Session Recording

All SSH sessions are recorded. This isn't optional.

Recordings include:
- Commands typed
- Command output
- Timing information

Stored at: `/var/log/bastion/sessions/`

Retention: 90 days (configurable)

---

## Audit Logs

### What's logged

- All logins/logouts
- All sudo commands
- All commands executed
- File access to sensitive paths
- SSH config changes
- User/group modifications

### Review regularly

```bash
# Recent sudo usage
sudo ausearch -k sudoers

# Failed login attempts
sudo journalctl -u sshd | grep -i fail

# Commands by specific user
grep "user=jane" /var/log/bastion/commands.log
```

---

## Network Security

### Firewall rules

Only SSH (port 22) should be open inbound. Nothing else.

### Source IP restrictions

If possible, limit SSH access to known IP ranges:
- Office networks
- VPN exit points
- Cloud provider NAT gateways

Configure in `inventory/group_vars/all.yml`:
```yaml
security_config:
  firewall:
    allowed_ssh_sources:
      - "10.0.0.0/8"
      - "192.168.1.0/24"
```

---

## Incident Response

### If you suspect compromise:

1. **Don't panic**
2. Capture evidence first
3. Check active sessions: `who`
4. Check recent logins: `last`
5. Check auth logs: `journalctl -u sshd`
6. Contact security team

### Immediate lockdown (if needed):

```bash
# Stop all SSH connections except yours
sudo iptables -A INPUT -p tcp --dport 22 -j DROP
```

Remember to undo this later.

---

## Patching

Automatic security updates are enabled by default.

Manual patching:
```bash
# Debian/Ubuntu
sudo apt update && sudo apt upgrade

# RHEL/CentOS
sudo dnf update
```

Check pending updates:
```bash
# Debian/Ubuntu
apt list --upgradable

# RHEL/CentOS
dnf check-update
```

---

## Hardening Checklist

Run through this quarterly:

- [ ] All users have valid need for access
- [ ] No shared accounts in use
- [ ] SSH host keys rotated in past year
- [ ] Fail2ban is running and banning
- [ ] AIDE baseline is current
- [ ] Audit logs shipping to central logging
- [ ] Automatic updates enabled
- [ ] No unauthorized software installed

---

## Don'ts

- **Don't** store credentials on the bastion
- **Don't** run production workloads here
- **Don't** disable session recording
- **Don't** add users without approval
- **Don't** open additional ports

The bastion is a gateway, not a workstation.
