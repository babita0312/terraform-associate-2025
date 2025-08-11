terraform {
  backend "s3" {
    bucket = "test-6-state-file-bthakur"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}