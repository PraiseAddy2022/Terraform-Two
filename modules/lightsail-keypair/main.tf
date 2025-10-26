# Generate a new private key using the TLS provider
resource "tls_private_key" "lightsail_key" {
  algorithm = var.algorithm
  rsa_bits  = var.rsa_bits
}

# Create a Lightsail key pair using the public key
resource "aws_lightsail_key_pair" "lightsail_key" {
  name       = var.key-name
  public_key = tls_private_key.lightsail_key.public_key_openssh
}

# Optionally, save the private key locally
resource "local_file" "private_key_pem" {
  content  = tls_private_key.lightsail_key.private_key_pem
  filename = var.filename
  file_permission = var.file_permission

}