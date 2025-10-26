provider "aws" {
    region = "us-east-1"

  
}

data "aws_instance" "d1" {
instance_id = "i-0f087106f43f622de"
  
}

resource "aws_instance" "server" {
    ami = data.aws_instance.d1.ami
    instance_type = data.aws_instance.d1.instance_type
    key_name = data.aws_instance.d1.key_name
    availability_zone = data.aws_instance.d1.availability_zone
  
}

data "aws_ami" "example" {
  executable_users = ["self"]
  most_recent      = true
  name_regex       = "^myami-[0-9]{3}"
  owners           = ["self"]

  filter {
    name   = "name"
    values = ["myami-*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}