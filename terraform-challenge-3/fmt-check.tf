provider "aws" {
  region = "ap-south-1"

}

resource "aws_iam_user" "name" {
  name = "test-user"
}