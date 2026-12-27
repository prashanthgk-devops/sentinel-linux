# Quick Command Reference (Prashanth G K)

- `ansible -i ansible/inventory.ini local -m ping` — test Ansible connection
- `ansible-playbook -i ansible/inventory.ini ansible/server-baseline.yml --check` — dry-run playbook
- `terraform init && terraform validate` — download provider and check syntax
- `terraform plan && terraform apply` — preview and create resources
- `terraform destroy` — clean up created resources
