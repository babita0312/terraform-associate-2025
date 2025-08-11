provider "aws" {
  region = "ap-south-1"
  
}

resource "aws_instance" "name" {
  ami           = "ami-002f6e91abff6eb96"
  instance_type = "t2.micro"   # change from t2.micro to t2.small to see the effect of ignore_changes
  tags = {
    Name = "MyInstance"
  }

  lifecycle {
    // ignore_changes = [tags]
       ignore_changes = [tags,instance_type]  # multiple attributes can be ignored
    // ignore_changes = all -- ignore all changes to the resource
  }
}


