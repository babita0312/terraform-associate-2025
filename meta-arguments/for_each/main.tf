variable "my_bucket" {
  type = map(string)
  default = {
    "Dev" = "ami-123"
    "Prod" = "ami-002f6e91abff6eb96"
  }
}

resource "aws_instance" "web_server" {
  for_each = var.my_bucket
  ami           = each.value
  instance_type = "t2.micro"
 tags = {
    Name = each.key
  }
 }
  
