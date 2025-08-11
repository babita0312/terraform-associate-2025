variable "kpnumber" {
  description = "A sample variable to demonstrate precedence"
  default     = 3
}

output "final_kpnumber_value" {
  value = var.kpnumber
}
