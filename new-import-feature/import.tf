// This Terraform configuration imports an existing AWS security group into the state file.
// and import block is used to import the security group with the specified ID.
// https://developer.hashicorp.com/terraform/language/import
provider "aws" {
    region = "ap-south-1"
}


import {
  to = aws_security_group.mysg
  id = "sg-0f8322d7bbd62d78e"
}