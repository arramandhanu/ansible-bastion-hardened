# Changelog

All notable changes to this project will be documented in this file.

Format based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.0.0] - 2026-01-16

### Added
- Initial release
- 6 Ansible roles: common, security_hardening, audit_logging, devops_tools, user_management, ssh_banner
- bastion-cli administration tool
- Multi-OS support (RHEL/CentOS 8-9, Ubuntu 20.04+, Debian 11+)
- Session recording with tlog/script
- Comprehensive auditd rules
- Fail2ban and firewall configuration
- AIDE file integrity monitoring
- Automatic security updates
- DevOps tools: kubectl, helm, terraform, cloud CLIs (AWS, GCP, Azure, Alibaba)
- Template-based user management
- Passwordless sudo for admin group
- Dynamic MOTD with system info
- Pre-login security banner
- User guide, admin guide, security guide, troubleshooting docs

### Security
- SSH hardened (key-only, no root, modern ciphers)
- Kernel hardening via sysctl
- Unused network protocols disabled
- Rate limiting on SSH

## [Unreleased]

### Planned
- Molecule test scenarios
- 2FA/MFA support
- SSH certificate authority integration
- Prometheus node exporter
- Log shipping to ELK/Loki
