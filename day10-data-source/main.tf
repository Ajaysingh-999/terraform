
data "aws_subnet" "ajay" {
  filter {
    name   = "tag:Name"
    values = ["ajay"]
  }
}

resource "aws_instance" "name" {
  ami           = "ami-04b938437b69a2c9c"
  instance_type = "t3.micro"
  subnet_id     = data.aws_subnet.ajay.id

  tags = {
    Name = "test"
  }
}