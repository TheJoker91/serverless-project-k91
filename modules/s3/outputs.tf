output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.website.id
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.website.arn
}

output "bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = aws_s3_bucket.website.bucket_regional_domain_name
}

output "bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.website.bucket_domain_name
}

output "website_endpoint" {
  description = "Website endpoint of the S3 bucket (HTTP only)"
  value       = aws_s3_bucket_website_configuration.website.website_endpoint
}

output "bucket_versioning_status" {
  description = "Versioning status of the bucket"
  value       = aws_s3_bucket_versioning.website.versioning_configuration[0].status
}
