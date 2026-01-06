variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "aws_account_id" {
  description = "AWS Account ID"
  type        = string
}

variable "environment" {
  description = "Environment (e.g. dev, stg, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  description = "Public subnets map"
  type = map(object({
    cidr = string
    az   = string
  }))
  default = {
    "public-subnet-1a" = { cidr = "10.0.1.0/24", az = "ap-northeast-1a" },
    "public-subnet-1c" = { cidr = "10.0.2.0/24", az = "ap-northeast-1c" },
  }
}

variable "private_subnets" {
  description = "Private subnets map"
  type = map(object({
    cidr = string
    az   = string
  }))
  default = {
    "private-subnet-1a" = { cidr = "10.0.3.0/24", az = "ap-northeast-1a" },
    "private-subnet-1c" = { cidr = "10.0.4.0/24", az = "ap-northeast-1c" },
  }
}



variable "alb_ingress_source_ip" {
  description = "Allowed source IP for ALB ingress"
  type        = string
  default     = "0.0.0.0/0" # サンプルとして広範囲なIPに変更
}

variable "s3_web_bucket_access_ip" {
  description = "IP CIDR allowed to access web S3 bucket"
  type        = string
  default     = "0.0.0.0/0" # サンプルとして広範囲なIPに変更
}

variable "web_bucket_name" {
  description = "Web S3 bucket name"
  type        = string
}

variable "storage_bucket_name" {
  description = "Storage S3 bucket name"
  type        = string
}

variable "api_ecr_image_tag" {
    description = "ECR repository image_tag"
  type        = string
  default     = "latest" # サンプル値に変更
}