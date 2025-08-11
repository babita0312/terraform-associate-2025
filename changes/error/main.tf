provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "ec2" {
  ami = "ami-002f6e91abff6eb96"
  instance_type = var.enviroment == "" ? "t2.micro" : "m5.large"
}

variable "enviroment" {
  default = "production"
}