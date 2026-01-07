variable "cidr_ipv4" {
  type        = string
  description = "CIDR bock for secrutiy Group"
}

variable "host_cidr_ipv4" {
  type        = string
  description = "IP cidr of my host"
}

variable "public_subnet_ec2" {
  type        = string
  description = "Public subnet for ec2 instances"
  default     = "10.0.1.0/24"
}

variable "public_subnet_alb" {
  type        = list(string)
  description = "Public subnet for alb"
  default     = ["10.0.2.0/24", "10.0.3.0/24"]
}

variable "availabity_zone" {
  type        = string
  description = "AZs for public subnets"
  default     = "eu-north-1a"
}

variable "availability_zones" {
  type        = list(string)
  description = "AZs for public subnets"
  default     = ["eu-north-1a", "eu-north-1b"]
}

#Instance IDS
variable "instance_ids" {
  type        = list(string)
  description = "EC2 instances ids"
}
