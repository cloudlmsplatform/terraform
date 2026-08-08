resource "aws_instance" "mongodb" {
  instance_type = var.instance_type
  key_name = var.key_name
  ami = var.ami
  subnet_id = var.subnet_id
  vpc_security_group_ids = [ var.vpc_security_group_ids ]
  root_block_device {
    volume_size = var.volume_size
    volume_type = "gp3"
  }
  tags = {
    key_name = var.instance_name
  }

}