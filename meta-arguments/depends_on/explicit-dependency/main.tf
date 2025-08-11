resource "aws_instance" "name" {
  ami           = "ami-002f6e91abff6eb96"
  instance_type = "t2.micro" 
  depends_on = [aws_s3_bucket.my_bucket] # This ensures the S3 bucket is created before the instance
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "bthakur-test-bucket-depends-on"  
  
}