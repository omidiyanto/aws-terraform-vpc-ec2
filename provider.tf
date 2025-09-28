terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.14.1"
    }
  }
  # (optional) Configure S3 as the Backend if you want, if not just comment it out
  backend "s3" {
    bucket         = "my-terraform-state-bucket-0027"
    key            = "terraform.tfstate"
    region         = "us-west-2"
  }
}

provider "aws" {
  # Configuration options
}