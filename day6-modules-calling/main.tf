module "ajay" {
  source        = "../Day6-ec2-modules"
  ami           = "ami-08c46876c64a927b8"
  instance_type = "t2.micro"
  availability_zone = "us-east-1a"
  tags = "deepak"


}