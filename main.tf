resource "aws_instance" "webserver" {
  ami = data.aws_ami.amazonlinux.id
  #ami = "ami-01a00762f46d584a1"
  instance_type = var.instancetype
  key_name = var.keypair
  count = 1
  vpc_security_group_ids = [ var.vpc_security_group_ids ]
  subnet_id = var.subnet
  root_block_device {
    volume_size = 10
    volume_type = "gp3"

  }
  tags = {
    Name = "webserver-${count.index}"
    instance_name = var.instancename
    Environment = var.environment
    managedby = "Terraform"
  }
  /*lifecycle {
    create_before_destroy = true
  }*/
  depends_on = [ aws_s3_bucket.documentstore ]
}
resource "aws_s3_bucket" "documentstore" {
  bucket = "aws-document-store-bucket"
  tags = {
    Name = "documentstore"
  }
}

/*
resource "aws_instance" "mongodb-uat" {
  ami = "ami-035827357e3c7e810"
  instance_type = "t3.micro"
  key_name = "training"
  subnet_id = "subnet-0d9695e108456c1d7"
  vpc_security_group_ids = ["sg-02195fa44149988f4"]

  tags = {
    Name = "mongodb-dev"
  }
}
*/
