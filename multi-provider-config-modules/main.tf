provider "aws" {
  region = "us-west-2"
}

provider "aws" {
    alias  = "mumbai"
    region = "ap-south-1"
}

module "sg" {
  source = "./module/network"
  providers = {
    aws.prod = aws.mumbai
  }
  
}