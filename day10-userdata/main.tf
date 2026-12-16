resource "aws_instance" "name" {
  ami           = "ami-04b938437b69a2c9c"
  instance_type = "t3.micro"
  user_data     = file("userdata.sh")

  tags = {
    Name = "test"
  }
}