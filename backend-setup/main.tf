provider "aws" {
  region = "ap-south-1"
}

# -----------------------------
# S3 Bucket for Terraform State
# -----------------------------

resource "aws_s3_bucket" "terraform_state" {
  bucket = "febin-terraform-state-01"

  tags = {
    Name    = "Terraform State Bucket"
    Project = "aws-secure-serverless-infra"
  }
}

# -----------------------------
# BLOCK PUBLIC ACCESS (CRITICAL SECURITY)
# -----------------------------

resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.terraform_state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# -----------------------------
# BUCKET OWNERSHIP CONTROL (BEST PRACTICE)
# -----------------------------

resource "aws_s3_bucket_ownership_controls" "ownership" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# -----------------------------
# ENABLE VERSIONING (STATE RECOVERY)
# -----------------------------

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

# -----------------------------
# ENABLE ENCRYPTION (SECURITY)
# -----------------------------

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# -----------------------------
# DYNAMODB TABLE FOR STATE LOCKING
# -----------------------------

resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name    = "Terraform Lock Table"
    Project = "aws-secure-serverless-infra"
  }
}