provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "myserver" {
  ami = "ami-0b09627181c8d5778"
  instance_type = "t2.micro" 

  tags = {
    Name = "MyWebServer"
  }

  key_name = "tf-demo"
  associate_public_ip_address = true
  security_groups =  [aws_security_group.web-sg01.name]  // this is for Default VPC  <vpc_security_group_ids --> if you have your own VPC>
  user_data = file("./server-script.sh")

  
}

resource "aws_security_group" "web-sg01" {
  name = "Allow HTTP port"
 
  ingress {
    from_port = 80
    to_port = 80    
    protocol ="TCP"
    cidr_blocks = ["0.0.0.0/0"]
  }

   ingress {
    from_port = 22
    to_port = 22    
    protocol ="TCP"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    cidr_blocks = ["0.0.0.0/0"]
    protocol ="-1"
  }
}

output "publicIP" {
  value = aws_instance.myserver.public_ip
}