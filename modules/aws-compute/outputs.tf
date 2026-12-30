output "instance_id" {
  value = aws_instance.vm.id
}

output "instance_name" {
  value = aws_instance.vm.tags["Name"]
}

output "private_ip" {
  value = aws_instance.vm.private_ip
}

output "public_ip" {
  value = aws_instance.vm.public_ip
}
