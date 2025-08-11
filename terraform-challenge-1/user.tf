provider "aws" {
  region = "ap-south-1"
}
data "aws_iam_users" "user" {}  // Fetch all IAM users in the account


data "aws_caller_identity" "current" {} # Fetch the current AWS account ID

resource "aws_iam_user" "lb" {
  name = "admin-users-${data.aws_caller_identity.current.account_id}"
}

output "users_name" {
  value = data.aws_iam_users.user.names
  
}

output "total_name" {
  value = length(data.aws_iam_users.user.names)
  
}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}
