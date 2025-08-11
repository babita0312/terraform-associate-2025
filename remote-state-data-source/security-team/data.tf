data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket         = "bthakur-5312663-state-management-demo"
    key            = "terraform/state"
    region         = "ap-south-1"
    use_lockfile   = true
    }
  }