module "mongodb_server" {
  source = "../terrafrom-modules/ec2"
  volume_size = var.volume_size
  subnet_id = var.subnet_id
  ami = data.aws_ami.al2023.id
  instance_type = var.instance_type
  vpc_security_group_ids = var.vpc_security_group_ids
  key_name = var.key_name
  instance_name = var.instance_name
}
/*
module "jenkins_server" {
  source = "../terrafrom-modules/ec2"
  volume_size = var.volume_size
  subnet_id = var.subnet_id
  ami = var.ami
  instance_type = "t3.small"
  vpc_security_group_ids = var.vpc_security_group_ids
  key_name = var.key_name
  instance_name = var.instance_name

}
module "servers" {
  for_each = var.servers
  source = "../terrafrom-modules/ec2"
  ami = var.ami
  key_name = var.key_name
  subnet_id = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids
  instance_type = each.value.instance_type
  volume_size = each.value.volume_size
  instance_name = each.key

}*/