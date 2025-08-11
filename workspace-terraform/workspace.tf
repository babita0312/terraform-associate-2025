locals {
    instance_type = {
        "dev"  = "t2.micro"
        "ppd" = "t3.small"
        "default" = "m5.large"
    }
}

resource "aws_instance" "ec2_instance" {
  ami           = "ami-0c55b159cbfafe1f0" 
  instance_type = local.instance_type[terraform.workspace]
  
  
}