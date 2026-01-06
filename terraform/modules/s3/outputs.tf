output "web_bucket_arn" {
  description = "ARN of the S3 web bucket"
  value       = aws_s3_bucket.web_bucket.arn
}

output "web_bucket_name" { 
  value = aws_s3_bucket.web_bucket.bucket
}

output "web_bucket_website_endpoint" {
  value = aws_s3_bucket_website_configuration.web_bucket_website.website_endpoint
}

output "storage_bucket_arn" {
  description = "ARN of the S3 storage bucket"
  value       = aws_s3_bucket.storage_bucket.arn
}

output "storage_bucket_name" {
  value = aws_s3_bucket.storage_bucket.bucket
}
