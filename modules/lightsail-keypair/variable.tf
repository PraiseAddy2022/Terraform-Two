variable "algorithm" {
  default = "RSA"
}

variable "rsa_bits" {
  description = "value"
  type = string
  default = "2048"
}

variable "key-name" {
  description = "the key name"
  default = "dev-key"
  type = string
}

variable "filename" {
  description = "local file"
  default = "praise file"
  type = string
}

variable "file_permission" {
  description = "The file permission"
  default = "0400"
  type = string
}