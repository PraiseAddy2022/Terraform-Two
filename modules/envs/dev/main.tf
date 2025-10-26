provider "aws" {
    region = "us-east-1"
  
}
module "s3" {
  source = "../../s3"
  bucket_name = "dev-bucket"
  region_name = "us-east-1"
}
module "key" {
  source = "../../keypair"
  key_name = "qakey"
  rsa_bits = 2048
}
module "lightsail_instance" {
  source = "../../lightsail"
  server_name = "dev-server"
  blueprint_id = "centos_stream_9"
}