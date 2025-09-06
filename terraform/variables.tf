variable "region" {
  type    = string
  default = "us-west-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  type    = string
  default = null
}

variable "my_ip_cidr" {
  type    = string
  default = null
}

variable "bucket_name" {
  description = "Unique name for the S3 bucket"
  type        = string
  default     = "iac-artifacts-hemasree"
}
