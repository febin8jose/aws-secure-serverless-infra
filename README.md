# AWS Secure Serverless Infrastructure

Production-ready AWS infrastructure using Terraform with secure networking and serverless architecture.

## Architecture

This project deploys:

* AWS Lambda
* Amazon RDS PostgreSQL
* AWS Secrets Manager
* VPC with private subnets
* Security Groups
* IAM Roles and Policies


## Features

* Infrastructure as Code using Terraform
* Lambda deployed inside private VPC
* RDS PostgreSQL secured with Security Groups
* Database credentials managed via AWS Secrets Manager
* Least-privilege IAM configuration
* Multi-subnet architecture
* Free Tier friendly setup

## Technologies Used

* Terraform
* AWS Lambda
* Amazon RDS
* Amazon VPC
* IAM
* Python

## Deployment

bash
terraform init
terraform validate
terraform plan
terraform apply

## Cleanup

bash
terraform destroy

## Security Best Practices

* No public database access
* Private subnet deployment
* Security Group restricted communication
* Infrastructure state excluded from Git

## Learning Objectives

This project demonstrates practical cloud engineering concepts including:

* Infrastructure as Code
* Serverless networking
* Secure cloud architecture
* Terraform state management
* AWS networking fundamentals