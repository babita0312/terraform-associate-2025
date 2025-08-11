resource "local_sensitive_file" "name" {
  content = var.password
  filename = "${path.module}/sensitive_file.txt"  # This file will be created
}

variable "password" {
   default     = "valuesensitive"
  
}

# local_sensitive_file "sensitive_file" - will create a file with sensitive content. no need to set sensitive = true
  