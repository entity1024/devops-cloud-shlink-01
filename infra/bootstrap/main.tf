
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"

  default_tags {
    tags = {
      Project     = "Shlink-DevOps"
      Environment = "prod"
      Owner       = "DevOps-Bootcamp"
      ManagedBy   = "Terraform"
    }
  }
}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "shlink-devops-tfstate-692278589851"

  lifecycle {
    prevent_destroy = true
  }
}
