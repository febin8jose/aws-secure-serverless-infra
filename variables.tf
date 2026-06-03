variable "region" {
  default = "ap-south-1"
}

variable "db_username" {
  description = "Database username"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "secret_name" {
  description = "Secrets Manager name"
  type        = string
  default     = "rds-postgres-secret"
}