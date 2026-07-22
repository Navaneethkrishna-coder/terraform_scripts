variable "aws_region" {
  description = "AWS Region"

  default = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 Instance Type"

  default = "t3.micro"
}

variable "ami_id" {
  description = "Ubuntu Linux 2026 AMI"
}

variable "bucket_name" {
  description = "Unique S3 Bucket Name"
}
