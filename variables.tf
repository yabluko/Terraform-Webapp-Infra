variable "host_cidr_ipv4" {
  type        = string
  description = "IP cidr of my host"
}


variable "aws_public_key_path" {
  type        = string
  description = "Path to the public SSH key"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
}

variable "public_key_name" {
  type        = string
  description = "Public key name for ssh key"
}
