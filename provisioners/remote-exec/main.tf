resource "aws_instance" "name" {
  ami = "ami-0b09627181c8d5778"
  instance_type = "t2.micro"
  key_name = "remote-exec-tf"
 
  tags = {
    Name = "RemoteExecDemo"
  }


  connection {
    type = "ssh"
    user = "ec2-user"
    private_key = file("./remote-exec-tf.pem")  
    host = self.public_ip
    
  }

  provisioner "file" {
    source      = "./remote-exec-tf.pem"
    destination = "/tmp/remote-exec-tf.pem"
  }

  provisioner "remote-exec" {
    inline = [
     "chmod +x /tmp/remote-exec-tf.pem",
      "echo 'Provisioning started'",
      "echo 'Hello, World!' > /tmp/hello.txt",
      "sudo yum update -y",
      "sudo yum install -y httpd",
      "sudo systemctl start httpd",
      "sudo systemctl enable httpd"
    ]
    
  }

}

/*
Using file("~/.ssh/tf-demo.pem") may not work as Terraform does not expand ~ to the home directory. 
Use the full path or ${path.module}/relative/path instead.
*/