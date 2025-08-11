variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

resource "random_id" "unique" {
  byte_length = 4
}

locals {
  
  unique_tag    = "${var.environment}-${random_id.unique.hex}"
}

resource "aws_s3_bucket" "example" {
  bucket = "example-bucket-${random_id.unique.hex}"

  tags = {
    Name        = "example"
    Environment = local.unique_tag
  }
}

resource "aws_instance" "example" {
  ami           = "ami-002f6e91abff6eb96"
  instance_type = "t2.micro"

  tags = {
    Name        = "example"
    Environment = local.unique_tag
  }
}

resource "aws_security_group" "sg-name" {
  name = "sg-name-${random_id.unique.hex}"

  tags = {
    Name       = "sg-name"
    Environment = local.unique_tag
  }
}
