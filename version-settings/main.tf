provider "aws" {
  region = "ap-south-1"
  
}

terraform {
    required_version = "1.12.2"
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 5.0"  # Specify the version of the AWS provider ~> 5.0 means any version >= 5.0 and < 6.0
        }
    }
} 

resource "aws_security_group" "name" {
  name = "my-security-group"
}


