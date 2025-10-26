provider "aws" {
region = "us-east-1"  
}

/*resource "aws_instance" "server1" {
  count = 2
  ami =  "ami-02f624c08a83ca16f"
  instance_type = "t2.micro"
  tags ={
   Name = "dev-${count.index}"
  }
}
*/

variable "instance_type" {
  type = list(string)
  default = [ "t2.micro","t3.small"]
}
resource "aws_instance" "name" {
  for_each = toset(var.instance_type)
  
  ami= "ami-02f624c08a83ca16f"
  instance_type = each.key
  lifecycle {
    create_before_destroy = true
  }
}