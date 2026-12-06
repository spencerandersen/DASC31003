output "s3_bucket_name" {
  description = "Name of the S3 static website bucket"
  value       = aws_s3_bucket.webapp.id
}

output "website_endpoint" {
  description = "Public HTTP endpoint for the static web app"
  value       = aws_s3_bucket_website_configuration.webapp.website_endpoint
}

output "cloudwatch_log_group" {
  description = "CloudWatch log group name"
  value       = aws_cloudwatch_log_group.webapp.name
}
