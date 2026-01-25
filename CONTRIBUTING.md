# Contributing

Thanks for your interest in contributing.

## How to Contribute

1. Fork the repo
2. Create a branch (`git checkout -b feature/your-feature`)
3. Make your changes
4. Run linting: `ansible-lint playbooks/ roles/`
5. Commit with a clear message
6. Push and open a PR

## Code Style

- Follow Ansible best practices
- Use YAML for all configs (not JSON)
- Include `name:` for every task
- Use `ansible.builtin.` prefix for modules
- Keep lines under 120 characters when possible

## Role Structure

Each role should have:
```
role-name/
├── meta/main.yml       # metadata and dependencies
├── defaults/main.yml   # default variables
├── tasks/main.yml      # task entry point
├── handlers/main.yml   # service handlers
├── templates/          # Jinja2 templates
└── vars/               # OS-specific vars (optional)
```

## Testing

Before submitting:
```bash
# Syntax check
ansible-playbook --syntax-check playbooks/site.yml

# Lint
ansible-lint playbooks/ roles/

# Dry run (if you have a test host)
ansible-playbook -i inventory/hosts.yml playbooks/site.yml --check
```

## Pull Request Guidelines

- One feature per PR
- Update README if adding new features
- Add yourself to contributors if you want

## Questions?

Open an issue.
