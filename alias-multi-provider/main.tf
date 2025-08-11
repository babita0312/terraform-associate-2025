resource "aws_security_group" "sg-mumbai" {
  name        = "Stage-firewall-mumbai"
}

resource "aws_security_group" "sg-sydney" {
  provider = aws.singapore
  name        = "Prod-firewall-singapore"
}



provider "aws" {
  alias   = "singapore"
  region  = "ap-southeast-1"
  
}