output "public_ip_of_webserver" {
  value = aws_instance.webserver.public_ip
}

output "instanceid" {
  value = aws_instance.webserver.id
}
output "webserver_private_ip" {
  value = aws_instance.webserver.private_ip
}
output "workspace" {
  value = terraform.workspace
}