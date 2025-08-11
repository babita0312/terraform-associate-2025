resource "aws_instance" "web" {
  ami                         = "ami-0b09627181c8d5778"
  instance_type               = "t3.small"
  monitoring                  = true
  instance_initiated_shutdown_behavior = "stop" # means that if the instance is stopped, it will not be terminated
  associate_public_ip_address = true
  disable_api_termination     = true
  hibernation                 = true  # allows the instance to be hibernated instead of terminated if it is stopped 

  root_block_device {
    volume_type = "gp3"
    volume_size = 8
    encrypted   = true
  }

  tags = {
    Name = "WebServer"
  }
}
