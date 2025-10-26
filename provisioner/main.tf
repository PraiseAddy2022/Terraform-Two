provider "aws" {
region = "us-east-1"  
}

resource "aws_instance" "server1" {
  ami =  "ami-02f624c08a83ca16f"
  instance_type = "t2.micro"
  
  }


 // provisioners ( local-exec, remote-exec provisioner) 
 //provisioner needs to be under a resource

 /*
resource = "null_resource" "name" {
  provisioner "file" {
    source = "text.txt"
    destination = "/tmp"
  }
provisioner "remote-exec" {
inline = ["sudo yum update -y"]
}
provisioner "remote-exec" {
command = "sleep 4"
}
/*