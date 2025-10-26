provider "aws" {
    region = "us-east-2"
  
}

module "s3" {
  source = "../../s3"
  bucket_name = "qa-bucket"
  region_name = "us-east-2"
}

module "lightsail_keypair" {
  source = "../../lightsail-keypair"
  algorithm = "RSA"
  rsa_bits = 4096
  key-name = "qa-key"
  //file_permission = 
  filename = "qa"
}


# Call the EBS module
module "ebs_volume" {
  source            = "../../../volume"
  availability_zone = "us-east-1a"
  size              = 20
  type              = "gp3"
  volume_name       = "test-ebs-volume"
  device_name       = "/dev/sdh"
  instance_id       =   "ami-02f624c08a83ca16f"
}