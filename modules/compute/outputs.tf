output "ec2_instance_ids" {
  value = aws_instance.ec2-ubuntu[*].id
}
