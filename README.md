# sentinel-linux

Status: Completed (v1.0)


## What's Inside

- scripts/system-baseline.sh — read-only OS, CPU, RAM, disk, network, and /etc permissions audit.

- scripts/resource-alert.sh — process checks and threshold-based root disk usage alert (DISK_LIMIT).

- docs/linux-basics-reference.md — Linux administration command reference.

- scripts/log-error-scanner.sh — fetches a remote file/log with curl and scans for error lines with line numbers.

- scripts/linux-security-audit.sh — simple host check for user info, sudo group, key file permissions, disk space, and running processes.

- docs/linux-permissions-notes.md — quick reference for Linux folders, permissions, vi, disk, and process commands.

- scripts/ec2-bootstrap.sh — Installs and starts Nginx on a fresh Ubuntu EC2 instance.

- scripts/aws-usage-report.sh — verifies AWS CLI credentials with aws sts get-caller-identity, then reports S3, EC2, Lambda, and IAM usage to both terminal and resourcetrack.txt via tee -a.

- ansible/inventory.ini & ansible/server-baseline.yml — idempotent local Ansible baseline playbook (changed=2 → changed=0).

- ansible/roles/sentinel_baseline/ — refactored Ansible Role with defaults/, tasks/, and Jinja2 templates/baseline-report.j2.

- terraform/ — local IaC starter (versions.tf, variables.tf, main.tf, outputs.tf) practicing init → validate → plan → apply → destroy.

## Project Structure

- scripts/ — Bash scripts for baseline, health, security audit, log scanning, AWS usage, and EC2 bootstrap.

- ansible/ — Ansible inventory and sentinel_baseline role.

- terraform/ — Starter Terraform local configuration.

- docs/ — Linux basics, command cheatsheet, and permissions notes.


## How to Run: 

- ./scripts/system-baseline.sh 

-  ./scripts/resource-alert.sh

- ./scripts/log-error-scanner.sh <url>

- ./scripts/linux-security-audit.sh

- ./scripts/ec2-bootstrap.sh — Bootstraps Nginx on a fresh Ubuntu server (run with sudo access).

- ./scripts/aws-usage-report.sh

- ansible-playbook -i ansible/inventory.ini ansible/server-baseline.yml

- cd terraform && terraform init && terraform plan && terraform apply (and terraform destroy to clean up)

## Real Errors & Fixes:

- GitHub SSH Permission denied (publickey) — fixed by generating ~/.ssh/id_ed25519 and adding the public key to GitHub.

- set -e + grep early exit — learned that grep returns exit code 1 when nothing matches, which causes set -e to halt the script immediately.

- chmod 777 vs chmod 755 — learned never to use 777 on production scripts (it makes files world-writable); use 755 for scripts and 644/400 for configs and keys

- Unable to parse inventory.ini — file wasn't saved yet (ls -l ansible/ showed total 0).

- Tested aws-usage-report.sh live against AWS region ap-south-1 using IAM user prashanth-admin and kept generated output files in .gitignore.

- ansible-core 2.20 INJECT_FACTS_AS_VARS deprecation warning — switched from ansible_env.HOME / ansible_hostname to ansible_facts['env']['HOME'] and ansible_facts['hostname'].

- Accidental nested sentinel-linux/ and ansible/ansible/ folders — caught via git status before committing and cleaned up safely.

- Terraform state hygiene — added .terraform/ and *.tfstate to .gitignore so local state files are never committed to GitHub.
