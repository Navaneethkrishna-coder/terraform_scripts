output "ec2_public_ip" {
  description = "Public IP of EC2 Instance"
  value       = aws_instance.web.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS of EC2 Instance"
  value       = aws_instance.web.public_dns
}

output "s3_bucket_name" {
  description = "S3 Bucket Name"
  value       = aws_s3_bucket.bucket.bucket
}
