resource "aws_instance" "demo-images" {
  ami           = "ami-002f6e91abff6eb96" 
  instance_type = "var.instance_type"   # unexpected variable usage
 }