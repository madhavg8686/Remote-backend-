# A small project that stores its state in the bucket from ../bootstrap.

terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }

  # The bucket and region come from backend.hcl
  backend "s3" {
    key          = "example/terraform.tfstate"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "suffix" {
  byte_length = 6
}

resource "aws_s3_bucket" "example" {
  bucket = "example-bucket-${random_id.suffix.hex}"
}

output "bucket_name" {
  value = aws_s3_bucket.example.bucket
}
