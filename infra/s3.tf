# 1. Create the private S3 bucket for The Sound Vault's storage.
#    Terraform label: cloudOpsBucket | Actual AWS name: sound-vault-gn-04
resource "aws_s3_bucket" "cloudOpsBucket" {
  bucket = "sound-vault-gn-04" # globally unique, lowercase, hyphens only
}

# 2. Public Access Block: Locks the bucket so nobody can bypass CloudFront
#    and hit the files directly through a public S3 URL.
resource "aws_s3_bucket_public_access_block" "cloudOpsBlock" {
  bucket = aws_s3_bucket.cloudOpsBucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 3. Draft the access policy rules (who can do what, and on which files).
data "aws_iam_policy_document" "cloud_ops_policy" {
  statement {
    # Actions allowed: read-only (least privilege)
    actions = ["s3:GetObject"]

    # Resource: the files inside the bucket (/*), not the bucket container itself
    resources = ["${aws_s3_bucket.cloudOpsBucket.arn}/*"]

    # Who is allowed to make the request: the AWS CloudFront service
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    # Condition: locks access down to ONLY my specific CloudFront distribution
    # (prevents any other CloudFront distribution from reading my bucket)
    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.cloud_ops_distribution.arn]
    }
  }
}

# 4. Attach (apply) the policy document we built above to the actual S3 bucket.
resource "aws_s3_bucket_policy" "cloud_ops_policy" {
  bucket = aws_s3_bucket.cloudOpsBucket.id
  policy = data.aws_iam_policy_document.cloud_ops_policy.json
}
