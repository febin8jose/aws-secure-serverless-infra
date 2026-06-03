# AWS Secure Serverless Infrastructure (Terraform)

This project builds a production-style AWS infrastructure using Terraform with secure networking, serverless compute, secure secrets management, and remote backend state handling.

---

## 🧱 Architecture Overview

This project provisions a secure and scalable AWS environment using Infrastructure as Code (IaC):

- AWS Lambda (Serverless compute)
- Amazon RDS PostgreSQL (private database)
- AWS Secrets Manager (secure credential storage)
- Amazon VPC (isolated networking)
- Private subnets across multiple AZs
- IAM roles with least privilege access
- Terraform remote backend (S3 + DynamoDB)

---

## 🚀 Features

- Infrastructure as Code using Terraform
- Serverless Lambda deployed inside VPC
- Secure RDS PostgreSQL in private subnet
- Database credentials managed via AWS Secrets Manager (no hardcoded secrets)
- Remote Terraform state using S3
- State locking using DynamoDB
- Least-privilege IAM configuration
- Multi-subnet architecture across AZs
- Free-tier friendly design

---

## 🔐 Security Implementation

- No hardcoded credentials in code
- Database credentials stored securely in AWS Secrets Manager
- RDS is not publicly accessible
- Lambda runs inside private VPC networking
- Terraform state stored securely in encrypted S3 bucket
- DynamoDB used for state locking to prevent concurrent modifications
- Security groups restrict all unnecessary inbound/outbound traffic
- Public access to backend S3 bucket is fully blocked

---

## 🛠️ Technologies Used

- Terraform
- AWS Lambda
- Amazon RDS (PostgreSQL)
- AWS VPC
- AWS IAM
- AWS Secrets Manager
- Amazon S3
- Amazon DynamoDB
- Python (Lambda runtime)

---

## 📦 Project Structure

aws-secure-serverless-infra/
│
├── backend-setup/        # S3 + DynamoDB backend setup
│   └── main.tf
│
├── main.tf               # Core infrastructure (VPC, Lambda, RDS)
├── variables.tf          # Input variables
├── outputs.tf            # Outputs (RDS endpoint, Secrets ARN)
├── providers.tf          # AWS provider configuration
├── backend.tf           # Remote backend configuration (S3)
├── index.py             # Lambda function code
├── .gitignore
└── README.md

---

## Deployment Workflow

Step 1: Backend Setup
cd backend-setup
terraform init
terraform apply

Step 2: Initialize Backend
terraform init -migrate-state

Step 3: Validate
terraform validate

Step 4: Plan
terraform plan

Step 5: Apply
terraform apply

Outputs
- RDS Endpoint
- Secrets Manager ARN

State Management
- Stored in S3
- Locked using DynamoDB

Destroy
terraform destroy

---

## Key Concepts

- Infrastructure as Code
- Remote backend setup
- State migration
- State locking
- Secure secrets management
- VPC networking
- Serverless architecture
- IAM least privilege

---

## Future Improvements

- CloudWatch Logs
- CI/CD with GitHub Actions
- Modular Terraform
- API Gateway integration
- Multi-environment setup


---