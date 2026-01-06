variable "web_bucket_name" {
  description = "Name of the S3 bucket for static website hosting"
  type        = string
}

variable "storage_bucket_name" {
  description = "Name of the S3 bucket for storage"
  type        = string
}

variable "web_bucket_access_ip_cidr" {
  description = "CIDR block for S3 web bucket access policy"
  type        = string
}

variable "environment" {
  description = "Environment tag"
  type        = string
}