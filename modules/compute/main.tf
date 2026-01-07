# Instances
resource "aws_instance" "ec2-ubuntu" {
  count                       = 2
  ami                         = var.ami
  instance_type               = var.type
  key_name                    = var.key_name
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  security_groups             = [var.security_group_id]
  tags = {
    Name = "${var.instance_name}-${count.index}"
  }
}
