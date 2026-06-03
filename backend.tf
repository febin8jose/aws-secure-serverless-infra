terraform {
  backend "s3" {
    bucket         = "febin-terraform-state-01"
    key            = "aws-secure-serverless-infra/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}