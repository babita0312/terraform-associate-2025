provider "aws" {
  region = "ap-south-1"

}

data "aws_ami" "Myimage" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-mantic-23.10-amd64-server-*"]
  }

}

resource "aws_instance" "MyOS" {
  ami           = data.aws_ami.Myimage.id
  instance_type = "t2.micro"
  /*key_name      = "tf-demo" */

  tags = {
    Name = "MyUbuntuInstance"
  }

}