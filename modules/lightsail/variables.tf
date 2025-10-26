variable "server_name" {
  description = "lightsail server"
  type = string
}

variable "availability_zone" {
  default = "us-east_1"
}

variable "bundle_id" {
  default = "nano_3_0"
}

variable "blueprint_id" {}

variable "env" {
  default = "dev"
}
variable "team" {
  default = "dev"
}