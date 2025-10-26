variable "key_name" {
  description = "keypair name"
  type =  string
}

variable "file_name" {
    description = "file name"
    type = string
    default = "dev.pem"
  
}

variable "rsa_bits" {
    description = "rsa siz"
    type =  number
    default = "2048"
  
}