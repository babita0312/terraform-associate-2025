variable "sensitive_file" {
  description = "The content of the sensitive file"
  type        = string
  sensitive   = true
  default = "valuesensitive"
  
}


resource "local_file" "foo" {
  content = var.sensitive_file
  filename = "${path.module}/sensitive_file.txt"  # This file will be created in the module directory
}