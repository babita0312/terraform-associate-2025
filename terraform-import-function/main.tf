provider "aws" {
    region = "ap-south-1"
}
resource "aws_vpc" "main" {
  cidr_block = "11.0.0.0/16"
  
}

resource "aws_vpc" "main2" {
  cidr_block = "12.0.2.0/24"
  tags = {
    Name = "my-vpc2"
  }
}



# terraform import aws_vpc.test_vpc vpc-id  ----> command to import the resource