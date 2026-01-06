provider "aws" {
  region  = var.aws_region
}

terraform {
  required_version = ">= 1.10.0, < 2.0.0"
  }