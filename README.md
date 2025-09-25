# Terraform Docker Task

## Objective
Provision a local Docker container using Terraform.

## Tools Used
- Terraform
- Docker

## Steps Performed
1. Initialize Terraform: `terraform init`
2. Plan infrastructure: `terraform plan -out=tfplan`
3. Apply infrastructure: `terraform apply "tfplan"`
4. Check running containers: `docker ps`
5. Verify Terraform state: `terraform state list`

## Docker Container Details
- Container Name: `my_nginx`
- Image Used: `nginx/nginx-ingress:latest`
- Ports: `8080 -> 80`

## Optional
- Destroy infrastructure when not needed: `terraform destroy`

## Notes
- `.gitignore` used to ignore sensitive files like `terraform.tfstate`.

