provider "aws" {
  region = "ap-south-1"
}

variable "ec2name" {
  type = string
}

resource "aws_instance" "db" {
  ami           = "ami-0b09627181c8d5778"
  instance_type = "t2.micro"

  tags = {
    Name = var.ec2name
  }
}

resource "aws_instance" "web" {
  ami                         = "ami-0b09627181c8d5778"
  instance_type               = "t2.micro"
  key_name                    = "tf-demo"
  associate_public_ip_address = true
  security_groups             = [module.jhooq-sg.sg_name] // this is for Default VPC  <vpc_security_group_ids --> if you have your own VPC>
  user_data                   = file("./server-script.sh") # this is the script to run on the instance

  tags = {
    Name = "WebServer"
  }
}


module "jhooq-sg" {
  source = "../sg"     #../ — Parent Directory 
}

output "web_instance_id" {
  value = aws_instance.web.id   # this is the web instance id 
}


# [module.jhooq-sg.sg_name] ---- you are getting the output from the sg module and using it in the web instance security group
# [module.jhooq-sg.aws_security_group.webtraffic.name] module.jhooq-sg doesn't directly expose aws_security_group.webtraffic.name; that resource is inside the module and terraform only exposes outputs that are defined in the module
# 1 ) you cannot directly access internal resources inside a module like "module.x.resource.y"
# 2 ) you must use output blocks in the module to expose values to the root module
