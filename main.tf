# VPC

resource "aws_vpc" "main" {
cidr_block = "10.0.0.0/16"

tags = {
Name = "secure-vpc"
}
}

# Private Subnet 1

resource "aws_subnet" "private_1" {
vpc_id            = aws_vpc.main.id
cidr_block        = "10.0.1.0/24"
availability_zone = "ap-south-1a"

tags = {
Name = "private-subnet-1"
}
}

# Private Subnet 2

resource "aws_subnet" "private_2" {
vpc_id            = aws_vpc.main.id
cidr_block        = "10.0.2.0/24"
availability_zone = "ap-south-1b"

tags = {
Name = "private-subnet-2"
}
}

# Lambda Security Group

resource "aws_security_group" "lambda_sg" {
name   = "lambda-sg"
vpc_id = aws_vpc.main.id

egress {
from_port   = 0
to_port     = 0
protocol    = "-1"
cidr_blocks = ["0.0.0.0/0"]
}
}

# RDS Security Group

resource "aws_security_group" "rds_sg" {
name   = "rds-sg"
vpc_id = aws_vpc.main.id

ingress {
from_port       = 5432
to_port         = 5432
protocol        = "tcp"
security_groups = [aws_security_group.lambda_sg.id]
}
}

# DB Subnet Group

resource "aws_db_subnet_group" "default" {
name = "main"

subnet_ids = [
aws_subnet.private_1.id,
aws_subnet.private_2.id
]
}

# PostgreSQL RDS

resource "aws_db_instance" "default" {
allocated_storage      = 20
db_name                = "mydb"
engine                 = "postgres"
engine_version         = "15"
instance_class         = "db.t3.micro"
username               = "postgres"
password               = "ChangeMe123!"
publicly_accessible    = false
skip_final_snapshot    = true
db_subnet_group_name   = aws_db_subnet_group.default.name
vpc_security_group_ids = [aws_security_group.rds_sg.id]
}

# IAM Role for Lambda

resource "aws_iam_role" "lambda_exec" {
name = "lambda-execution-role"

assume_role_policy = jsonencode({
Version = "2012-10-17"
Statement = [{
Action = "sts:AssumeRole"
Effect = "Allow"
Principal = {
Service = "lambda.amazonaws.com"
}
}]
})
}

# Lambda Basic Execution Role

resource "aws_iam_role_policy_attachment" "lambda_basic" {
role       = aws_iam_role.lambda_exec.name
policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Lambda VPC Access Role

resource "aws_iam_role_policy_attachment" "lambda_vpc" {
role       = aws_iam_role.lambda_exec.name
policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

# Lambda Function

resource "aws_lambda_function" "app" {
filename      = "function.zip"
function_name = "secure-lambda"
role          = aws_iam_role.lambda_exec.arn
handler       = "index.handler"
runtime       = "python3.11"

vpc_config {
subnet_ids = [
aws_subnet.private_1.id,
aws_subnet.private_2.id
]

security_group_ids = [
  aws_security_group.lambda_sg.id
]

}
}
