/*variable "ami" {
  default = "ami-035827357e3c7e810"
  description = "it is ami of ec2"
}*/

variable "instancetype" {
  type = string
  description = "instancetype choosen t3.micro"
}

variable "keypair" {
  type = string
}
variable "subnet" {
  type = string
}
variable "instancename" {
  type = string
}
variable "environment" {
  type = string
}
variable "vpc_security_group_ids" {
  type = string
}