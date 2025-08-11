resource "aws_instance" "name" {
  ami           = "ami-002f6e91abff6eb96"
  instance_type = "t2.micro"
    # No explicit depends_on, so it will implicitly depend on the security group
  vpc_security_group_ids = [aws_security_group.sg-demo.id] 
}
resource "aws_security_group" "sg-demo" {
  name        = "prod-implicit-dependency"  # invalid value for name (cannot begin with sg-) 
  description = "Security group for demo instance"
  
}