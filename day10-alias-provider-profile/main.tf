resource "aws_instance" "name" {
  ami           = "ami-04b938437b69a2c9c"
  instance_type = "t3.micro"
  tags = {
    Name = "test"
  }
}
resource "aws_s3_bucket" "name" {
  bucket   = "dev-test-prod-ajay"
  provider = aws.ajay
}

  # us-west-2