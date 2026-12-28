resource "aws_cloudfront_origin_access_control" "cloud_ops_oac"{
name = "cloud_ops_oac"
description                       = "OAC for The Sound Vault private S3 bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
  }
