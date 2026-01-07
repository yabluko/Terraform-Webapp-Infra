output "ec2_public_subnet_id" {
  value = aws_subnet.ec2_public.id
}

output "ec2_security_group_id" {
  value = aws_security_group.web_sg.id
}

output "alb_public_subnet_ids" {
  value = aws_subnet.alb_public[*].id
}
