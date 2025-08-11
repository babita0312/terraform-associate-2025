provider "aws" {
  region = "ap-south-1"  
  
}

resource "aws_iam_user" "lb-user" {
  name = "lb-user.${count.index}"
  count = 3
  path = "/system/" # This is the path for the IAM user 
  
}

output "arn" {
  value = aws_iam_user.lb-user[*].arn  # Splat expression to get all ARNs of the IAM users
  
}