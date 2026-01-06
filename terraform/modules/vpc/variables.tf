variable "region" {
  description = "AWS Region"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "enable_dns_support" {
  description = "Enable DNS support in the VPC"
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in the VPC"
  type        = bool
  default     = true
}

variable "public_subnets" {
  description = "Map of public subnets with CIDR and AZ"
  type = map(object({
    cidr = string
    az   = string
  }))
}

variable "private_subnets" {
  description = "Map of private subnets with CIDR and AZ"
  type = map(object({
    cidr = string
    az   = string
  }))
}


variable "igw_name" {
  description = "Name of the Internet Gateway"
  type        = string
}

variable "s3_gateway_endpoint_name" {
  description = "Name of the S3 Gateway Endpoint"
  type        = string
}

variable "public_route_table_name" {
  description = "Name of the Public Route Table"
  type        = string
}

variable "private_route_table_name" {
  description = "Name of the Private Route Table"
  type        = string
}

variable "environment" {
  description = "Environment tag"
  type        = string
}