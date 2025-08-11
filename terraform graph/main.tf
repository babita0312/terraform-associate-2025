provider "aws" {
  region = "ap-south-1"
  
}

resource "aws_eip" "lb_eip" { # Elastic IP for Load Balancer
  domain = "vpc"
  
}

resource "aws_security_group" "example_sg" {
  name        = "attribute_sg"
}
  
resource "aws_vpc_security_group_ingress_rule" "ingress" {
  security_group_id = aws_security_group.example_sg.id  # Security Group ID 
  description       = "Allow HTTPS traffic from specific IP"

  cidr_ipv4 = "${aws_eip.lb_eip.public_ip}/32" # Replace with your IP or CIDR block 
  from_port = 443
  to_port = 443
  ip_protocol = "tcp"
}
  
resource "aws_instance" "my_instance" {
    ami           = "ami-002f6e91abff6eb96"
    instance_type = "t2.micro"
}