#Cloud Provider and Region

provider "aws" {
  region = "us-east-1"
}

#Terraform Settings

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}