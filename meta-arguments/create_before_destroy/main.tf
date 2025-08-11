provider "aws" {
  region = "ap-south-1"
  
}
// This code snippet demonstrates the use of the `create_before_destroy` lifecycle meta-argument in Terraform.

// ami-0f918f7e67a3323f0 -ubuntu-22.04
resource "aws_instance" "name" {
  ami           = "ami-002f6e91abff6eb96"
  instance_type = "t2.micro"
  tags = {
    Name = "MyInstance"
  }

  lifecycle {
    create_before_destroy = true
  }
}


