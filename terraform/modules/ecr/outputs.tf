output "api_ecr_repository_name" {
  description = "Name of the ECR repository for API"
  value       = aws_ecr_repository.api_ecr.name
}

# ./modules/ecr/outputs.tf
output "ecr_repository_url" {
  description = "The full URI of the ECR repository"
  value       = aws_ecr_repository.api_ecr.repository_url # aws_ecr_repository.this は modules/ecr 内でリポジトリを定義しているリソース名
}