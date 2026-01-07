variable "type" {
  type        = string
  description = "EC2 instance type for the web server"
  default     = "t3.micro"
}


variable "ami" {
  type        = string
  description = "AMI id for ec2 instance"
  default     = "ami-0fa91bc90632c73c9"
}

variable "key_name" {
  type        = string
  description = "Key name value"
}

variable "instance_name" {
  type        = string
  description = "Name for ec2 instance"
}

variable "subnet_id" {
  type        = string
  description = "Public subnet id"
}

variable "security_group_id" {
  type        = string
  description = "Security Group Id"
}
