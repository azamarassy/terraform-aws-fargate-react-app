variable "region" {
  description = "AWS Region"
  type        = string
}

variable "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "task_definition_family" {
  description = "Family name for the ECS task definition"
  type        = string
}

variable "task_cpu" {
  description = "CPU for the ECS task"
  type        = number
  default     = 512 # 0.5 vCPU
}

variable "task_memory" {
  description = "Memory for the ECS task"
  type        = number
  default     = 1024 # 1GB
}

variable "ecs_task_execution_role_arn" {
  description = "ARN of the ECS task execution role"
  type        = string
}

variable "ecs_task_role_arn" {
  description = "ARN of the ECS task role"
  type        = string
}

variable "container_name" {
  description = "Name of the container in the task definition"
  type        = string
}

variable "ecr_repository_url" {
  description = "URL of the ECR repository"
  type        = string
}

variable "container_image_tag" {
  description = "Image tag for the container"
  type        = string
}

variable "container_port" {
  description = "Port the container listens on"
  type        = number
  default     = 3000
}

variable "ecs_service_name" {
  description = "Name of the ECS service"
  type        = string
}

variable "desired_task_count" {
  description = "Desired number of tasks for the ECS service"
  type        = number
  default     = 1
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for ECS service"
  type        = list(string)
}

variable "ecs_security_group_id" {
  description = "ID of the security group for ECS tasks"
  type        = string
}

variable "alb_target_group_arn" {
  description = "ARN of the ALB target group"
  type        = string
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name"
  type        = string
}




variable "s3_storage_bucket_name" {
  description = "Name of the S3 storage bucket"
  type        = string
}

variable "environment" {
  description = "Environment tag"
  type        = string
}

variable "ecr_repository_name" {
  description = "Name of the ECR repository"
  type        = string
}