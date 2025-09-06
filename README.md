# Automated Cloud Infrastructure Deployment and Management

## Prereqs
- Terraform >= 1.5, AWS CLI v2 (configured), Azure CLI (logged in), Ansible, Git.

## Terraform (AWS EC2 + S3 + remote state)
- `cd terraform && terraform init && terraform apply`
- Outputs: EC2 public IP, bucket name.

## CloudFormation (VPC)
- `aws cloudformation deploy --template-file cloudformation/vpc.yml --stack-name simple-vpc-stack`

## Azure ARM (VM + Public IP)
- `az group create -n iac-assignment-rg -l westus`
- `az deployment group create -g iac-assignment-rg --template-file azure/vm.json --parameters sshPublicKey="$(cat ~/.ssh/id_rsa.pub)"`

## Ansible (Nginx)
- Update `ansible/inventory.ini` with EC2 IP and key path
- `cd ansible && ansible-playbook nginx.yml`

## Screenshots
- See `screenshots/` folder.

## Notes
- Provider versions pinned; idempotent Ansible; logging enabled.
