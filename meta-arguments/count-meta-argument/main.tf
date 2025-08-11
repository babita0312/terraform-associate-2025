variable "iam_user" {
  type = list(string)
  # default = ["user-01", "user-02", "user-03"]
  # default = ["user-01", "user-02", "user-03","user-04"] -- adding new user at the end
  default = ["user-0","user-01", "user-02", "user-03"]
  
}
// Before (with count, which causes issue):
resource "aws_iam_user" "name" {
  name = var.iam_user[count.index] 
  count = 4   # identical value, but different index
  path = "/system/"
}

# After (with for_each, safer):

/* resource "aws_iam_user" "name" {
  for_each = toset(var.iam_user)   # Using toset to ensure unique values
  name     = each.value


} */