variable "region" {
  description = "AWS Region"
  type        = string
}

variable "vpce_sg_id" {
  type        = string
}

variable "vpc_id" {
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for ECS service"
  type        = list(string)
}