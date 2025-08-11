resource "aws_iam_user" "myUser" {
  name = "myUser-billing_dept"

  tags = merge(
    {
      Name = "myUser-billing_dept"
      Dept = var.billing_dept != null ? var.billing_dept : "default"
    }
  )
}