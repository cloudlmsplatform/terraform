variable "instance_type" {
  type = string
}

variable "ami" {
  type = string
}
variable "key_name" {
  type = string
}
variable "vpc_security_group_ids" {
  type = string
}
variable "subnet_id" {
  type = string
}
variable "volume_size" {
  type = number
}
variable "instance_name" {
  type = string
}
variable "servers" {
  type = map(object({
    volume_size = number
    instance_type = string
  }))
}