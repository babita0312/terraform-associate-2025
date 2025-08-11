output "users_name" {
  value = aws_iam_user.name.name
}

resource "aws_iam_user" "name" {
  name = "test-user"
}