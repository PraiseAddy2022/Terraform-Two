# EBS Volume
# -------------------------------
resource "aws_ebs_volume" "ebs" {
  availability_zone = var.size
  size              = var.size        
  type              = var.type               

  tags = {
    Name = var.volume_name
  }
}

# Attach Volume to Instance

resource "aws_volume_attachment" "ebs-attachment" {
  device_name = var.device_name                     
  volume_id   = var.volume_id_id
  instance_id = var.instance_id
  
}