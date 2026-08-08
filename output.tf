output "public_ip_of_webserver" {
  value = aws_instance.webserver[0].public_ip
}
/*
output "instanceid" {
  value = aws_instance.webserver.id
}
output "webserver_private_ip" {
  value = aws_instance.webserver.private_ip
}
output "workspace" {
  value = terraform.workspace
}*/
/*
output "monogdb_public_ip" {
  value = aws_instance.mongodb-uat.public_ip
}
 output "mongodb_private_ip" {
   value = aws_instance.mongodb-uat.private_ip
 }
 output "mongodb_instance_id" {
   value = aws_instance.mongodb-uat.id
 }
 */