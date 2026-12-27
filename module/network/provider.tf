terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
        version = "> 6.0"
        source = "hashicorp/aws"
    }
  }
}

provider "aws" {
    region = var.provider_region
    
}
