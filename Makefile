# Makefile for common tasks

.PHONY: help lint test deploy clean

help:
	@echo "Available targets:"
	@echo "  lint    - Run ansible-lint and yamllint"
	@echo "  test    - Run syntax check and validation"
	@echo "  deploy  - Deploy to bastion hosts"
	@echo "  clean   - Remove temporary files"

lint:
	@echo "Running yamllint..."
	yamllint -d relaxed . || true
	@echo "Running ansible-lint..."
	ansible-lint playbooks/ roles/

test:
	@echo "Syntax check..."
	ansible-playbook --syntax-check playbooks/site.yml
	@echo "Validation..."
	ansible-playbook tests/test-playbook.yml

deploy:
	ansible-playbook -i inventory/hosts.yml playbooks/site.yml

deploy-check:
	ansible-playbook -i inventory/hosts.yml playbooks/site.yml --check --diff

clean:
	find . -name "*.retry" -delete
	find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
	find . -name "*.pyc" -delete
