resource "aws_lightsail_instance" "server1" {
  name              = var.server_name
  availability_zone = var.availability_zone
  blueprint_id      = var.blueprint_id
  bundle_id         = var.bundle_id
  //key_pair_name     = "some_key"
  tags = {
    env = var.env
    team = var.team
  }
}