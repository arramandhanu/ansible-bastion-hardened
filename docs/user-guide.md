# User Guide

Quick reference for daily operations on the bastion host.

---

## Connecting

```bash
ssh your-username@bastion.example.com
```

You'll see:
1. Security banner (legal notice)
2. MOTD with system info
3. Your shell prompt

---

## Basic Commands

### Check who's online
```bash
who
bastion-cli audit sessions
```

### View your groups
```bash
groups
id
```

### View recent commands (audit)
```bash
bastion-cli audit view 50
```

---

## Working with Kubernetes

```bash
# Set context
kubectx production

# Set namespace  
kubens my-app

# Common aliases (pre-configured)
k get pods          # kubectl get pods
kgp                 # same as above
kl pod-name         # kubectl logs
kex pod-name bash   # exec into pod
```

---

## Working with Cloud CLIs

### AWS
```bash
aws sts get-caller-identity
aws s3 ls
```

### GCP
```bash
gcloud auth login
gcloud config set project my-project
```

### Azure
```bash
az login
az account show
```

### Alibaba
```bash
aliyun configure
aliyun ecs DescribeInstances
```

---

## File Transfers

Use `scp` through the bastion:

```bash
# From your laptop to remote server via bastion
scp -o ProxyJump=user@bastion file.txt user@internal-server:/path/

# Or configure in ~/.ssh/config on your laptop:
Host internal-*
    ProxyJump bastion
```

---

## Tips

1. **Your session is recorded** - all commands are logged
2. **Use tmux** for long-running tasks
3. **Don't store secrets** on the bastion - use vault or SSM
4. **Report issues** to your platform team

---

## Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+R` | Search command history |
| `Ctrl+L` | Clear screen |
| `Ctrl+A` | Beginning of line |
| `Ctrl+E` | End of line |

---

## Getting Help

```bash
bastion-cli help
kubectl --help
terraform --help
```

Questions? Contact your platform team.
