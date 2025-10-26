# Generate a new RSA key pair locally
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = var.rsa_bits
}

# public key in aws
resource "aws_key_pair" "key1" {
  key_name   = var.key_name
  public_key = tls_private_key.ssh_key.public_key_openssh
}

# download key
resource "local_file" "privatekey" {
  filename        = var.file_name
  content         = tls_private_key.ssh_key.private_key_openssh
  file_permission = 0400
}

