output "instance_id" {
  value = aws_instance.mongodb.id
}

output "instance_public_ip" {
  value = aws_instance.mongodb.public_ip
}
output "instance_private_ip" {
  value = aws_instance.mongodb.private_ip
}