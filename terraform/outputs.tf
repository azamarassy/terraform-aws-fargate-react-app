output "alb_dns_name" {
  description = "The DNS name of the ALB"
  value       = module.alb.alb_dns_name
}

output "s3_web_bucket_endpoint" {
  description = "The website endpoint of the S3 web bucket"
  value       = module.s3.web_bucket_website_endpoint
}

output "web_bucket_name" {
  description = "The name of the web S3 bucket."
  value       = module.s3.web_bucket_name
}

output "dynamodb_table_name" {
  description = "The name of the DynamoDB table"
  value       = module.dynamodb.table_name
}

output "ecr_repository_url" {
  description = "The full URI of the ECR repository"
  value       = module.ecr.ecr_repository_url
}

output "ecs_cluster_name" {
  value = module.ecs.ecs_cluster_name
}

output "ecs_service_name" {
  value = module.ecs.ecs_service_name
}

output "ecs_task_definition_family" {
  value = module.ecs.ecs_task_definition_family
}