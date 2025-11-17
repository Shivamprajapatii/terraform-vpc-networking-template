# Defines the cloud provider (AWS, Azure, GCP), region, backend etc.

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.20.0"
    }
  }
}

provider "aws" {
    region = "ap-south-2"
}
