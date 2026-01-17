# Terraform AWS Infrastructure Project

A Terraform project that sets up AWS infrastructure: VPCs, subnets, security groups, and EC2 instances across multiple regions.

## What This Creates

- **4 VPCs**: 2 using count (10.1.0.0/16, 10.2.0.0/16) + 2 in different regions
- **2 Subnets**: One for each count-based VPC
- **Security Group**: Allows SSH (22), HTTP (80), HTTPS (443) from anywhere
- **EC2 Instance**: t3.micro in the first subnet
- **Remote State**: S3 backend with DynamoDB locking

## Quick Start

**Prerequisites**: Terraform >= 1.0, AWS CLI configured, S3 bucket `terraform-nti-task2`, DynamoDB table `terraform-day2`

```bash
terraform init      # Initialize and configure S3 backend
terraform plan      # Preview changes
terraform apply     # Create resources
terraform destroy   # Clean up everything
```

## Project Structure

- `provider.tf` - AWS providers (us-east-1, eu-west-1)
- `vpc.tf` - VPCs using provider aliases
- `vpc-count.tf` - VPCs created with count
- `subnet.tf` - Subnets for VPCs
- `secgp.tf` - Security group with dynamic rules
- `ec2_withfunction.tf` - EC2 instance
- `locals.tf` - Local variables (ports, tags)
- `statebackend.tf` - S3 backend config

## Customization

- **Ports**: Edit `locals.tf` → `ingress_ports = [22, 80, 443]`
- **VPC Count**: Edit `vpc-count.tf` → `count = 2`
- **Instance Type**: Edit `ec2_withfunction.tf` → `instance_type = "t3.micro"`

## Notes

⚠️ Security group allows `0.0.0.0/0` - restrict for production  
🔒 State stored in S3 (`terraform-nti-task2`) with encryption

## Resources

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform State Management](https://www.terraform.io/docs/language/state/index.html)
