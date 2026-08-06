variable "ami" {
  default = "ami-035827357e3c7e810"
  description = "it is ami of ec2"
}

variable "instancetype" {
  default = "t3.micro"
  description = "instancetype choosen t3.micro"
}

variable "keypair" {
  default = "training"
}
variable "subnet" {
  default = "subnet-0bcc30caff315eb5e"
}