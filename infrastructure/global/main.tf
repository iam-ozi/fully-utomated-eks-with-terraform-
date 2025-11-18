terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket         = "fully-automated-eks-ozi"
    key            = "global/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "fully-automated-eks-terraform-lock"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "state" {
  bucket = "fully-automated-eks-ozi"
}

resource "aws_dynamodb_table" "lock" {
  name         = "fully-automated-eks-terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
