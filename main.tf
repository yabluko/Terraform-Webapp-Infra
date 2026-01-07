terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Key pair
resource "aws_key_pair" "ssh-key" {
  key_name   = var.public_key_name
  public_key = var.aws_public_key_path
}

# AWS Instance
module "my_aws_instance" {
  source            = "./modules/compute"
  instance_name     = "yurii_ec2_instance"
  key_name          = aws_key_pair.ssh-key.key_name
  subnet_id         = module.my_vpc.ec2_public_subnet_id
  security_group_id = module.my_vpc.ec2_security_group_id
}

# VPC
module "my_vpc" {
  source         = "./modules/vpc"
  cidr_ipv4      = "10.0.0.0/16"
  instance_ids   = module.my_aws_instance.ec2_instance_ids
  host_cidr_ipv4 = var.host_cidr_ipv4
}

