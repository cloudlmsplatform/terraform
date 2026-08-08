output "intance_id" {
  value = module.mongodb_server.instance_id
}
output "private_ip" {
  value = module.mongodb_server.instance_private_ip
}

output "public_ip" {
  value = module.mongodb_server.instance_public_ip
}