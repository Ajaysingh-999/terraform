
variable "env" {
    type = list(string)
    default = ["dev", "prod"]
  
}

resource "aws_instance" "name" {
    ami = "ami-04b938437b69a2c9c"
    instance_type = "t3.micro"
    for_each = toset(var.env) # toset not folows any order like list (index)
    tags = {
        Name = each.value
    }
}