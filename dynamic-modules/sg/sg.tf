provider "aws" {
  region = "ap-south-1"
}

variable "ingressrules" {
  type = list(number)
  default = [80,443]
}

variable "egressrules" {
  type = list(number)
  default = [80,443,25,8080,22]
}

output "sg_name" {
  value = aws_security_group.webtraffic.name
}
resource "aws_security_group" "webtraffic" {
  name = "Allow HTTP"

  dynamic "ingress" {
    iterator = port   # 'port' is the iterator used to loop through the list of ports
    for_each = var.ingressrules # this is the list of ports you want to allow ingress traffic on 
    content {
      from_port = port.value
      to_port = port.value
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  dynamic "egress" {
    iterator = port    # it's optional to use an iterator, but it helps in understanding the context
    for_each = var.egressrules
    content {
      from_port = port.value
      to_port = port.value
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
}

/*
dynamic blocks in terraform are used to create multiple similar blocks of code without repeating yourself.
variable "sg_ports" {
  type = list(number)
  description = "List of ports to allow in the security group"
  default = [80, 443, 22,8080, 9000]
} 

resource "aws_security_group" "sg01" {
  name = "dynamic-sg"
  description = "ingress and egress rules for dynamic security group"

  dynamic "ingress" {
    for_each = var.sg_ports
    content {
      from_port = ingress.value
      to_port = ingress.value
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
}
  
*/