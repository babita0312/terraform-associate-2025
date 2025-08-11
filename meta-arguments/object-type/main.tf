variable "items" {
  type = object({Name = string, UserID = number})
  description = "A list of items to iterate over."
  
}
output "my-object" {
    value = var.items
    description = "This is an object type variable that contains Name and UserID."
}   