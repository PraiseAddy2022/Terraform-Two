provider "aws" {
  region = "us-east-1"
  alias = "useast1"
}
provider "aws" {
region = "us-east-2"
alias = "useast2"
}
// t5o be created in use1
resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16"
  provider = aws.useast1
}
//and this in use2
resource "aws_vpc" "vpc2" {
  cidr_block = "192.162.0.0/16"
  provider = aws.useast2
}
