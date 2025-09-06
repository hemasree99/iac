variable "instance_type" { type = string }
variable "key_name" {
  type    = string
  default = null
}

variable "my_ip_cidr" {
  type    = string
  default = null
}
