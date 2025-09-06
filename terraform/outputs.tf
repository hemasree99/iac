output "ec2_public_ip" { value = module.web_server.public_ip }
output "bucket_name"   { value = aws_s3_bucket.artifact_bucket.bucket }
