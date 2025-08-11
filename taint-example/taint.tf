provider "aws" {
    region = "ap-south-1"
}
resource "aws_instance" "demo-images" {
  ami           = "ami-002f6e91abff6eb96"
  instance_type = "t2.micro" 
  security_groups = [aws_security_group.demo-sg.name] 
    tags = {
        Name = "demo-instance"
    }
   key_name = "tf-demo"
}

resource "aws_security_group" "demo-sg" {
  name        = "demo-sg"
  description = "Demo security group"
  
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    }
 ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}