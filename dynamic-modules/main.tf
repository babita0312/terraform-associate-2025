provider "aws" {
  region = "ap-south-1"
}

module "db" {
  source = "./db"
  ec2name = "Name for DB"
}