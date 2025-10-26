variable "availability_zone" {
  description = "The AZ where the EBS volume will be created"
  type        = string
  default = "us-east-1a"
}

variable "size" {
  description = "The size of the EBS volume in GB"
  type        = number
  default     = 10
}

variable "type" {
  description = "The type of the EBS volume (gp3, gp2, io1, etc.)"
  type        = string
  default     = "gp3"
}

variable "volume_name" {
  description = "The name tag for the EBS volume"
  type        = string
}

variable "device_name" {
  description = "The device name to attach to the instance"
  type        = string
  default     = "/dev/pad"
}

variable "instance_id" {
  description = "The ID of the EC2 instance to attach the volume to"
  type        = string
  default = "ami-0c55b159cbfafe1f0"
}

variable "volume_id_id" {
  description = "The ID of the volume to"
  type        = string
  default = "vol-0a1b2c3d4e5f67890"
}

variable "name-tag" {
  default = "DevOps"
}
