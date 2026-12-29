output "cloudfront_domain_name" {
  description = "The public URL for The Sound Vault CloudFront distribution"
  value       = aws_cloudfront_distribution.your_distribution_label.domain_name
}

output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution (useful for cache invalidations)"
  value       = aws_cloudfront_distribution.cloudOpsDistrubtion.id
}

output "cloudOpsBucket" {
  description = "The name of the private S3 bucket storing frontend files"
  value       = aws_s3_bucket.cloudOpsBucket.id
}
