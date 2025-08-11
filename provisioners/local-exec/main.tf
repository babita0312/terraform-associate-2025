resource "aws_instance" "name" {
  ami = "ami-0b09627181c8d5778"
  instance_type = "t2.micro"

  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ip.txt"   
  }
}

/*
# ${self.private_ip} - means the private IP of the instance being created and
"self" refers to the current resource instance
${} is used to interpolate the value of the private IP address into the command meaning 
that the command will write the private IP address of the instance to a file named private_ip.txt

*/