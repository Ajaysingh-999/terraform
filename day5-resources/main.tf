resource "aws_vpc" "find" {
    cidr_block = "10.0.0.0/16"
    tags = {
        name = "find"
    }
  
}

resource "aws_subnet" "find_subnet" {
    vpc_id = aws_vpc.find.id
    cidr_block = "10.0.0.0/24"
    tags = {
        name = "find_subnet"
    }
}
resource "aws_subnet" "find_subnet-prt" {
    vpc_id = aws_vpc.find.id
    cidr_block = "10.0.1.0/24"
    tags = {
        name = "find_subnet-prt"
    }

}
resource "aws_internet_gateway" "find_igw" {
    vpc_id = aws_vpc.find.id
    tags = {
        name = "find_igw"
    }
}

