output "vpc_id" {
  value = aws_vpc.this.id
}

output "subnet_ids" {
  value = { for k, v in aws_subnet.public : k => v.id }
}

output "base_security_group_id" {
  value = aws_security_group.base.id
}
