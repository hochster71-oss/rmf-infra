terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "rmf-terraform-state"
    key            = "rmf/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "rmf-terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "RMF"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
