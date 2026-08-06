resource "aws_s3_bucket" "statelockingbucket" {
  bucket = "terraform-remotestate-bucket-1098"
  tags = {
    Name = "terraform-statefile-bucket"
    Environment = "UAT"
  }
}
resource "aws_s3_bucket_versioning" "statelockingbucketversioning" {
  bucket = aws_s3_bucket.statelockingbucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_dynamodb_table" "statelocking_table" {
    name = "tfstatelockingtable"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "LockID"
    attribute {
      name = "LockID"
      type = "S"
    }
  
}