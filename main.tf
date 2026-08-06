resource "aws_instance" "webserver" {
  ami = var.ami
  instance_type = var.instancetype
  key_name = var.keypair
  vpc_security_group_ids = [ "sg-02195fa44149988f4" ]
  subnet_id = var.subnet
  root_block_device {
    volume_size = 10
    volume_type = "gp3"

  }
  tags = {
    Name = "webserver-nginx"
    Environment = "UAT"
    managedby = "Terraform"
  }
}