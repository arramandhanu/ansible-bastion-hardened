<p align="center">
  <img src="https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white" alt="Ansible">
  <img src="https://img.shields.io/badge/Shell_Script-121011?style=for-the-badge&logo=gnu-bash&logoColor=white" alt="Shell Script">
  <img src="https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black" alt="Linux">
  <img src="https://img.shields.io/badge/Security-FF6B6B?style=for-the-badge&logo=hackaday&logoColor=white" alt="Security">
</p>

<h1 align="center">🏰 Bastion Host</h1>

<p align="center">
  <strong>Enterprise-Grade Bastion Host Configuration with Ansible</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.0.0-blue.svg" alt="Version">
  <img src="https://img.shields.io/badge/license-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/ansible-2.12+-red.svg" alt="Ansible">
  <img src="https://img.shields.io/badge/platforms-RHEL%20%7C%20Debian-orange.svg" alt="Platforms">
</p>

<p align="center">
  <a href="#-features">Features</a> •
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-architecture">Architecture</a> •
  <a href="#-roles">Roles</a> •
  <a href="#-cli-tool">CLI Tool</a> •
  <a href="#-documentation">Documentation</a>
</p>

---

## 🎯 Overview

A comprehensive Infrastructure as Code (IaC) solution for provisioning and hardening bastion hosts for **DevOps**, **Platform Engineering**, and **SRE** teams. Built with security best practices, comprehensive audit logging, and a beautiful CLI for day-to-day administration.

```
+==============================================================================+
|                        Bastion Host Architecture                             |
+==============================================================================+
|                                                                              |
|    +----------+         +------------------+         +--------------------+  |
|    |  Users   | --SSH-> |   Bastion Host   | --SSH-> | Internal Servers   |  |
|    +----------+         |                  |         +--------------------+  |
|                         | * Hardened SSH   |                                 |
|                         | * Audit Logging  |                                 |
|                         | * Session Rec.   |                                 |
|                         | * DevOps Tools   |                                 |
|                         +------------------+                                 |
|                                                                              |
+==============================================================================+
```

## ✨ Features

### 🔐 Security Hardening
| Feature | Description |
|---------|-------------|
| **SSH Hardening** | Key-only auth, disabled root login, modern ciphers (Ed25519, Curve25519) |
| **Fail2ban** | Brute-force protection with configurable ban time and retries |
| **Firewall** | UFW (Debian) / firewalld (RHEL) with rate limiting |
| **AIDE** | File integrity monitoring with daily checks and email alerts |
| **Auto-Updates** | Automatic security patches (unattended-upgrades / dnf-automatic) |
| **Kernel Hardening** | Sysctl tuning for network and memory protection |
| **Unused Protocols** | Disable DCCP, SCTP, RDS, TIPC kernel modules |

### 📋 Audit & Compliance
| Feature | Description |
|---------|-------------|
| **Session Recording** | Full terminal recording with tlog or script command |
| **Command Logging** | Every command logged to syslog with user, timestamp, PWD |
| **auditd** | System call auditing for logins, sudo, file changes, commands |
| **Log Rotation** | Automated rotation with compression and 90-day retention |
| **Centralized Logs** | Ready for rsyslog forwarding to SIEM |
| **Login Tracking** | All SSH logins tracked with IP, time, and duration |

### 🛠️ DevOps Tools
| Category | Tools |
|----------|-------|
| **Kubernetes** | kubectl, helm, k9s, kubectx, kubens, stern |
| **Cloud CLIs** | AWS CLI v2, gcloud SDK, Azure CLI, Alibaba Cloud CLI, GitHub CLI |
| **Infrastructure** | Terraform, Packer, Ansible, ansible-lint |
| **Containers** | Docker CLI, Podman, crictl |
| **Text Processing** | jq, yq, vim, neovim, ripgrep, fzf |
| **Networking** | curl, wget, nmap, tcpdump, mtr, traceroute, netcat |
| **Monitoring** | htop, iotop, ncdu, dstat |
| **Version Control** | git, git-lfs, GitHub CLI |

### 👥 User Management
| Feature | Description |
|---------|-------------|
| **Template-Based** | YAML templates for user provisioning with Ansible |
| **Group-Based Sudo** | Passwordless sudo for bastion-admins group |
| **SSH Keys** | Automated SSH key deployment with Ed25519 support |
| **Password Policy** | Configurable min/max days, warning period, inactive lock |
| **Multi-Key Support** | Users can have multiple SSH keys (laptop, desktop, etc.) |
| **Account Expiry** | Optional account expiration dates for contractors |

### 🖥️ CLI Administration Tool
| Feature | Description |
|---------|-------------|
| **Interactive User Creation** | Step-by-step wizard with group selection |
| **User Listing** | View all bastion users with groups and last login |
| **Audit Viewer** | Search and view command audit logs |
| **Session Monitor** | See active SSH sessions in real-time |
| **System Status** | Quick health check (CPU, memory, disk, services) |
| **Colorful Output** | Unicode icons, colors, and formatted tables |

### 🎨 Login Experience
| Feature | Description |
|---------|-------------|
| **Security Banner** | Pre-login warning about authorized access |
| **Dynamic MOTD** | System info (hostname, IP, uptime, load, disk) |
| **Quick Commands** | Helpful command hints shown at login |
| **Session Warning** | Clear notice that session is being recorded |
| **Custom Branding** | Configurable organization name and messages |

### ⚙️ Infrastructure
| Feature | Description |
|---------|-------------|
| **Multi-OS Support** | RHEL/CentOS 8-9, Ubuntu 20.04+, Debian 11+ |
| **Idempotent** | Safe to run multiple times without side effects |
| **Tagged Roles** | Deploy specific components with `--tags` |
| **Dry Run** | Test changes with `--check` before applying |
| **Fact Caching** | Faster subsequent runs with Redis/JSON caching |
| **Vault Ready** | Sensitive vars can be encrypted with ansible-vault |

## 🚀 Quick Start

### Prerequisites

- **Control Node**: macOS, Linux, or WSL with Ansible 2.12+
- **Target Hosts**: RHEL/CentOS 8+ or Debian/Ubuntu 20.04+
- **SSH Access**: Root or sudo access to target hosts

### Installation

```bash
# Clone the repository
git clone https://github.com/your-org/bastion-host.git
cd bastion-host

# Install Ansible (if not installed)
pip install ansible ansible-lint

# Update inventory with your hosts
vim inventory/hosts.yml
```

### Configuration

```bash
# Review and customize variables
vim inventory/group_vars/all.yml

# Validate configuration
ansible-playbook tests/test-playbook.yml --check
```

### Deployment

```bash
# Full deployment
ansible-playbook -i inventory/hosts.yml playbooks/site.yml

# Deploy specific roles
ansible-playbook -i inventory/hosts.yml playbooks/site.yml --tags security

# Dry run
ansible-playbook -i inventory/hosts.yml playbooks/site.yml --check
```

## 📁 Architecture

```
bastion-host/
├── ansible.cfg                 # Ansible configuration
├── inventory/
│   ├── hosts.yml               # Inventory file
│   └── group_vars/
│       └── all.yml             # Global variables
├── playbooks/
│   ├── site.yml                # Main playbook
│   ├── create-user.yml         # User creation
│   └── test-playbook.yml       # Validation
├── roles/
│   ├── common/                 # Base system config
│   ├── security_hardening/     # SSH, firewall, fail2ban
│   ├── audit_logging/          # Audit and session recording
│   ├── devops_tools/           # DevOps CLI tools
│   ├── user_management/        # User and sudo config
│   └── ssh_banner/             # Login banner
├── cli/
│   └── bastion-cli             # Administration CLI
├── templates/
│   └── users/                  # User templates
└── tests/                      # Validation tests
```

## 🎭 Roles

### Common
Base system configuration including packages, timezone, NTP, and kernel tuning.

### Security Hardening
- SSH server hardening with modern algorithms
- Fail2ban for intrusion prevention
- UFW/firewalld configuration
- AIDE file integrity monitoring
- Automatic security updates

### Audit Logging
- auditd for system call auditing
- tlog/script for session recording
- Command history to syslog
- Log rotation and archival

### DevOps Tools
- Kubernetes: kubectl, helm, k9s, kubectx, stern
- Cloud: AWS, GCP, Azure, Alibaba CLIs
- IaC: Terraform, Packer
- Utilities: jq, yq, vim, tmux, fzf

### User Management
- Template-based user creation
- Group-based sudo configuration
- SSH key management
- Password policy enforcement

### SSH Banner
- Pre-login security warnings
- Dynamic MOTD with system info
- Customizable branding

## 💻 CLI Tool

The `bastion-cli` provides a beautiful command-line interface for administration:

```bash
$ bastion-cli help

╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║   🚀 Bastion CLI Manager                                                     ║
║   Professional Bastion Host Administration Tool                              ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝

USAGE:
    bastion-cli <command> [subcommand] [options]

COMMANDS:

    user         User management commands
      create     Create a new user (interactive)
      list       List all bastion users
      delete     Delete a user

    audit        Audit log management
      view       View recent audit logs
      search     Search logs by keyword
      sessions   Show active sessions

    status       System status and health
      system     Show system information
      users      Show user statistics

    version      Show version information
    help         Show this help message
```

### Examples

```bash
# Create a new user interactively
sudo bastion-cli user create

# List all bastion users
bastion-cli user list

# View last 100 audit entries
bastion-cli audit view 100

# Check system status
bastion-cli status system
```

## 👥 User Templates

Create users using YAML templates:

```yaml
# templates/users/user-johndoe.yml
username: johndoe
full_name: "John Doe"
email: johndoe@company.com
groups:
  - bastion-admins
ssh_public_keys:
  - "ssh-ed25519 AAAA... johndoe@laptop"
shell: /bin/bash
```

Deploy with:
```bash
ansible-playbook -i inventory/hosts.yml playbooks/create-user.yml \
  -e "user_file=templates/users/user-johndoe.yml"
```

## 🔧 Configuration

### SSH Configuration

```yaml
# inventory/group_vars/all.yml
ssh_config:
  port: 22
  permit_root_login: "no"
  password_authentication: "no"
  max_auth_tries: 3
  allowed_groups:
    - bastion-admins
    - bastion-users
```

### User Groups

| Group | Access Level | Use Case |
|-------|--------------|----------|
| `bastion-admins` | Full sudo (passwordless) | Administrators |
| `bastion-users` | Limited sudo | Regular users |
| `bastion-auditors` | Read-only | Compliance auditors |
| `bastion-services` | Full sudo | Automation/CI |

## 🧪 Testing

```bash
# Syntax validation
ansible-playbook --syntax-check playbooks/site.yml

# Configuration validation
ansible-playbook tests/test-playbook.yml

# Linting
ansible-lint playbooks/ roles/

# CLI validation
bash -n cli/bastion-cli
```

## 📖 Documentation

- [User Guide](docs/user-guide.md) - Daily operations guide
- [Admin Guide](docs/admin-guide.md) - Administration and configuration
- [Security Guide](docs/security-guide.md) - Security best practices
- [Troubleshooting](docs/troubleshooting.md) - Common issues and solutions

## 🤝 Contributing

Contributions are welcome! Please read our [Contributing Guide](CONTRIBUTING.md) for details.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Ansible](https://www.ansible.com/) - Automation platform
- [CIS Benchmarks](https://www.cisecurity.org/) - Security hardening guidelines
- The DevOps community for inspiration and best practices

---

<p align="center">
  Made with ❤️ by the DevOps Team
</p>
