resource "null_resource" "demo" {
  provisioner "local-exec" {
    command = "echo Hi"
  }

  /* 
  triggers = {
    always_run = "${timestamp()}"
  }
 */
}