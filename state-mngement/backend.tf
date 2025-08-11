terraform {
  backend "s3" {
    bucket         = "bthakur-5312663-state-management-demo"
    key            = "terraform/state"
    region         = "ap-south-1"
    use_lockfile = true
    
  }
}