# Prints the live CloudFront URL in the terminal after terraform apply
# so we don't have to go digging through the AWS Console to find it
output "cloudfront_domain_name" {
  description = "The public URL for The Sound Vault CloudFront distribution"
  value       = aws_cloudfront_distribution.cloud_ops_distribution.domain_name
}

# Prints the CloudFront distribution ID so it's easy to grab later
# when we need to clear/invalidate the cache after frontend updates
output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution (useful for cache invalidations)"
  value       = aws_cloudfront_distribution.cloud_ops_distribution.id
}

# Prints the private S3 bucket name so we know exactly where to upload frontend files
output "s3_bucket_name" {
  description = "The name of the private S3 bucket storing frontend files"
  value       = aws_s3_bucket.cloudOpsBucket.id
}
# Prints key CloudFront and S3 details so we don't have to hunt in the AWS Console