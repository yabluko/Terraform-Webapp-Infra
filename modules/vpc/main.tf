# VPC
resource "aws_vpc" "main" {
  cidr_block       = var.cidr_ipv4
  instance_tenancy = "default"
  tags = {
    Name = "yurii-vpc"
  }
}

# Subnets
# Public Subnets for EC2
resource "aws_subnet" "ec2_public" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnet_ec2
  availability_zone = var.availabity_zone

  tags = {
    Name = "ec2-sb-1"
  }
}

# Public Subnets for ALB
resource "aws_subnet" "alb_public" {
  count             = length(var.public_subnet_alb)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnet_alb[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = {
    Name = "alb-sb-${count.index + 1}"
  }
}

# EC2 Security Group
resource "aws_security_group" "web_sg" {
  vpc_id      = aws_vpc.main.id
  name        = "web_sg"
  description = "Allow HTTP and SSH"

  tags = {
    Name = "yurii-ec2-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "web_allow_ssh" {
  security_group_id = aws_security_group.web_sg.id

  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
  cidr_ipv4   = var.host_cidr_ipv4
}

resource "aws_vpc_security_group_ingress_rule" "web_allow_http" {
  security_group_id            = aws_security_group.web_sg.id
  referenced_security_group_id = aws_security_group.alb_sg.id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "web_allow_any" {
  security_group_id = aws_security_group.web_sg.id

  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}

# ALB Security Group
resource "aws_security_group" "alb_sg" {
  name        = "alb_sg"
  description = "Allow HTTP"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "yurii-alb-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_allow_http" {
  security_group_id = aws_security_group.alb_sg.id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "alb_allow_http" {
  security_group_id            = aws_security_group.alb_sg.id
  referenced_security_group_id = aws_security_group.web_sg.id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

}

# Internet Gateway 
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "yurii-internet-gateway"
  }
}

# Route Table
resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
  tags = {
    Name = "rt-yurii"
  }
}

resource "aws_route_table_association" "ec2_subnet_assoc" {
  subnet_id      = aws_subnet.ec2_public.id
  route_table_id = aws_route_table.rt.id
}

resource "aws_route_table_association" "alb_subnet_assoc" {
  count          = length(var.public_subnet_alb)
  subnet_id      = aws_subnet.alb_public[count.index].id
  route_table_id = aws_route_table.rt.id
}


# Load Balancer 
resource "aws_lb" "external_lb" {
  name               = "yurii-external-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]

  subnets = aws_subnet.alb_public[*].id
}


# Load Balancer Target Group
resource "aws_lb_target_group" "target_elb" {
  name     = "yurii-lb-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    path     = "/"
    port     = 80
    protocol = "HTTP"
  }
}

# Load Balacner Group Attachment web_1
resource "aws_lb_target_group_attachment" "web_1" {
  target_group_arn = aws_lb_target_group.target_elb.arn
  target_id        = var.instance_ids[0]
  port             = 80
}

# Load Balacner Group Attachment web_2
resource "aws_lb_target_group_attachment" "web_2" {
  target_group_arn = aws_lb_target_group.target_elb.arn
  target_id        = var.instance_ids[1]
  port             = 80
}

resource "aws_lb_listener" "external_lb" {
  load_balancer_arn = aws_lb.external_lb.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_elb.arn
  }
}
