terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ----------------------------
# Security Group
# ----------------------------
resource "aws_security_group" "web_sg" {

  name        = "terraform-web-sg"
  description = "Allow SSH and HTTP"

  ingress {
    description = "SSH"

    from_port = 22
    to_port   = 22
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"

    from_port = 80
    to_port   = 80
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-Web-SG"
  }
}

# ----------------------------
# EC2 Instance
# ----------------------------
resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = "terraform_project_key" # Replace with the exact AWS key pair name

  security_groups = [aws_security_group.web_sg.name]

  user_data = file("userdata.sh")

  tags = {
    Name = "Terraform-Web-Server"
  }
}
# ----------------------------
# S3 Bucket
# ----------------------------
resource "aws_s3_bucket" "bucket" {

  bucket = var.bucket_name

  tags = {
    Name = "Terraform-Bucket"
  }
}

# ----------------------------
# Enable Versioning
# ----------------------------
resource "aws_s3_bucket_versioning" "versioning" {

  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
