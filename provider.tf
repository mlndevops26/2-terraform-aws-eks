terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.28.0"
        }
    }
    backend "s3" {
        bucket = "laksh-devops-100s"
        key = "terraform-aws-eks-dev"
        region = "us-east-1"
        use_lockfile = true
    }
}

provider "aws" {
    region = "us-east-1"
}

provider "aws" {
  alias = "mumbai"
  region = "ap-south-1"
}