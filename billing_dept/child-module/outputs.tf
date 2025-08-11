output "user_name" {
  value = aws_iam_user.myUser.name
}

output "user_tags" {
  value = aws_iam_user.myUser.tags
}