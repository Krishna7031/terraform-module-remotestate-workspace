# Terraform Infrastructure with Modular Architecture

A production-ready Infrastructure as Code (IaC) solution built with Terraform, demonstrating enterprise-level best practices including modular design, state management, and environment isolation.

## 🎯 Project Overview

This project showcases a scalable and maintainable Terraform infrastructure setup designed for real-world team collaboration. The infrastructure is built with reusable modules, isolated environments using workspaces, and a secure remote backend—all while following DevOps best practices and AWS Free Tier constraints.

## ✨ Key Features

- **Modular Architecture**: Reusable Terraform modules for VPC and EC2 ensuring DRY principles and scalability
- **Environment Isolation**: Multiple Terraform workspaces (dev, staging) for managing separate environments without state conflicts
- **Remote State Management**: Secure S3-backed remote state with DynamoDB locking for safe team collaboration
- **Production-Grade Security**: Sensitive files excluded via `.gitignore` and secure credential handling
- **Scalable Design**: Clean separation of concerns enabling easy addition of new infrastructure components
- **AWS Best Practices**: Leverages AWS Free Tier while demonstrating enterprise deployment patterns

  
## 🛠️ Tech Stack

- **Infrastructure as Code**: Terraform
- **Cloud Provider**: Amazon Web Services (AWS)
- **State Management**: Amazon S3 + DynamoDB
- **Environment Management**: Terraform Workspaces
- **Version Control**: Git/GitHub
- **Operating System**: Linux

## 📋 Prerequisites

- Terraform >= 1.0
- AWS CLI configured with credentials
- AWS account with Free Tier or billing enabled
- Git for version control

## 🚀 Getting Started

### 1. Clone the Repository
git clone https://github.com/Krishna7031/terraform-module-remotestate-workspace.git
cd terraform-module-remotestate-workspace


### 2. Initialize Remote Backend

First, set up the S3 bucket and DynamoDB table for remote state:
cd backend/
terraform init
terraform apply
This creates:
- **S3 Bucket**: Stores your `.tfstate` files securely
- **DynamoDB Table**: Manages state locks to prevent concurrent modifications

### 3. Configure Environments

Update `environments/dev/terraform.tfvars` and `environments/staging/terraform.tfvars` with your AWS region and infrastructure settings:
region = "us-east-1"
instance_type = "t2.micro"
environment = "dev"

### 4. Initialize Terraform Workspaces

Create and switch to dev workspace
terraform workspace new dev
terraform workspace select dev

Create staging workspace
terraform workspace new staging

### 5. Plan and Apply Infrastructure

Deploy to dev environment
terraform plan -var-file="environments/dev/terraform.tfvars"
terraform apply -var-file="environments/dev/terraform.tfvars"

Deploy to staging environment
terraform workspace select staging
terraform plan -var-file="environments/staging/terraform.tfvars"
terraform apply -var-file="environments/staging/terraform.tfvars"

### 6. Verify Deployment

View all resources
terraform show

Check workspace state
terraform workspace list

View outputs
terraform output
## 🔑 Key Implementations

### Modular Architecture
Each module (VPC, EC2, Security) is self-contained with its own:
- `main.tf` - Core resource definitions
- `variables.tf` - Input variables
- `outputs.tf` - Exported values for other modules

This approach ensures **code reusability** and **maintainability** across projects.

### Terraform Workspaces
Separate workspaces for `dev` and `staging` environments allow you to:
- Manage multiple environments from the same configuration
- Prevent state file conflicts
- Test infrastructure changes safely before production deployment

### Remote State with S3 + DynamoDB

**S3 Backend Benefits:**
- Centralized state storage accessible by all team members
- State versioning and backup
- Secure encryption at rest

**DynamoDB State Locking:**
- Prevents simultaneous modifications
- Ensures data consistency during team collaboration
- Automatically released after operations complete

### Security Best Practices

Your `.gitignore` excludes:
.terraform/ # Provider binaries and cached data
*.tfstate # State files with sensitive info
.tfstate. # State backups
terraform.tfvars # Variables with secrets
infra-key-ec2 # SSH private keys

## 📊 Project Structure Details

| Folder | Purpose |
|--------|---------|
| `modules/vpc` | Reusable VPC module with subnets, internet gateways |
| `modules/ec2` | Reusable EC2 module for compute instances |
| `modules/security` | Security groups and network ACLs |
| `environments/dev` | Development environment variables |
| `environments/staging` | Staging environment variables |
| `backend/` | S3 + DynamoDB remote state configuration |

## 🎓 Learning Outcomes

Through this project, I mastered:

✅ **Modular Terraform Design**: Built reusable, DRY infrastructure components  
✅ **State Management**: Configured secure remote backends with locking mechanisms  
✅ **Environment Isolation**: Used workspaces to manage dev, staging, and production-like setups  
✅ **Team Collaboration**: Implemented practices that enable safe concurrent infrastructure changes  
✅ **AWS Services**: Leveraged S3, DynamoDB, VPC, EC2, and security groups  
✅ **Infrastructure as Code**: Versioned infrastructure definitions with Git  

## 📝 Production Deployment

For production use, consider:

Add Terraform Cloud integration for better state management
terraform {
cloud {
organization = "your-org"
workspaces {
name = "production"
}
}
}

Enable state locking
dynamodb_table = "terraform-locks"

Use secrets management for sensitive variables
Consider HashiCorp Vault or AWS Secrets Manager
## 🔒 Security Considerations

- Never commit `.tfstate` files to Git
- Rotate SSH keys periodically (stored in `infra-key-ec2`)
- Use IAM roles instead of access keys when possible
- Enable MFA for AWS account
- Regularly audit S3 bucket and DynamoDB access logs

## 🤝 Team Collaboration Workflow

1. Team member creates a new workspace for their feature
2. Applies changes isolated to that workspace
3. Peer reviews the `terraform plan` output
4. Merges to main branch after approval
5. Main branch automatically applies to production workspace

## 📈 Scaling Beyond Free Tier

Once you outgrow AWS Free Tier, consider:

- Multi-region deployments using multiple state files
- Auto Scaling Groups for dynamic capacity
- RDS for managed databases
- CloudFront for global content delivery
- AWS Backup for automated disaster recovery

## 🐛 Troubleshooting

**State Lock Timeout?**
Force unlock (use with caution)
terraform force-unlock <LOCK_ID>

**Provider Version Conflicts?**
Upgrade providers
terraform init -upgrade

**Module Not Found?**
Reinitialize modules
terraform get -update


## 📄 License

Apache 2.0

---

**Project Duration**: July 2025  
**Repository**: [GitHub Link](https://github.com/Krishna7031/terraform-module-remotestate-workspace)  
**Skills Demonstrated**: Terraform • Infrastructure as Code (IaC) • AWS • Linux • GitHub • Modular Design • State Management




