resource "aws_s3_bucket" "cloudOpsBucket" {
  bucket = "sound-vault-gn-04" # swap in your preferred unique lowercase name
}

resource "aws_s3_bucket_public_access_block" "cloudOpsBlock" {
  bucket = aws_s3_bucket.cloudOpsBucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
