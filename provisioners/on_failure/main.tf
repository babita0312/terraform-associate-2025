resource "aws_iam_user" "uaer-lb" {
  name = "user-lb"

  provisioner "local-exec" {
    command = "echo1 'User created with name: ${self.name}'"
    //on_failure = continue  # Continue execution even if this provisioner fails
    
  }
  
}