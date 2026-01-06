variable "aws_account_id" {
  description = "AWS Account ID"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "s3_access_policy_name" {
  description = "Name of the S3 access IAM policy"
  type        = string
}

variable "dynamodb_access_policy_name" {
  description = "Name of the DynamoDB access IAM policy"
  type        = string
}

variable "web_s3_arn" {
  description = "ARN of the S3 web bucket"
  type        = string
}

variable "storage_s3_arn" {
  description = "ARN of the S3 storage bucket"
  type        = string
}

variable "ecs_task_execution_role_name" {
  description = "Name of the ECS task execution role"
  type        = string
}

variable "ecs_task_role_name" {
  description = "Name of the ECS task role"
  type        = string
}

variable "environment" {
  description = "Environment tag"
  type        = string
}

variable "dynamodb_table_arn" {
  description = "ARN of the DynamoDB table"
  type        = string
}