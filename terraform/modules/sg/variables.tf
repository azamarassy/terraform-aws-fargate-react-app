variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "alb_sg_name" {
  description = "Name of the ALB Security Group"
  type        = string
}

variable "alb_ingress_cidr" {
  description = "CIDR block for ALB ingress rule"
  type        = string
}

variable "ecs_sg_name" {
  description = "Name of the ECS Security Group"
  type        = string
}


variable "environment" {
  description = "Environment tag"
  type        = string
}

variable "vpc_cidr" {
  description = "value"
  type        = string
}