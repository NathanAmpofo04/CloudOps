resource "aws_cloudfront_origin_access_control" "cloud_ops_oac" {
  name                              = "cloud_ops_oac"
  description                       = "OAC for The Sound Vault private S3 bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

data "aws_cloudfront_cache_policy" "caching_optimized" {
  name = "Managed-CachingOptimized"
}

resource "aws_cloudfront_distribution" "cloud_ops_distribution" {
  enabled             = true
  default_root_object = "index.html"

  origin {
    domain_name              = aws_s3_bucket.cloudOpsBucket.bucket_regional_domain_name
    origin_access_control_id = aws_cloudfront_origin_access_control.cloud_ops_oac.id
    origin_id                = "sound-vault-s3-origin"
  }

  default_cache_behavior {
    target_origin_id       = "sound-vault-s3-origin"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]

    cache_policy_id = data.aws_cloudfront_cache_policy.caching_optimized.id
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}
