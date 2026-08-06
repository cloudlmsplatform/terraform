#this block is used for storing statefile
terraform {
  backend "s3" {
    bucket = "terraform-remotestate-bucket-1098"
    key = "infrastructure/statefiles/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "tfstatelockingtable"
    encrypt = true

  }
}
