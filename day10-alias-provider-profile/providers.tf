provider "aws" {
    region = "us-east-1"
    profile = "default"
  
}
provider "aws" {
    alias = "ajay"
    region = "us-west-2"
  profile = "ajay"
}