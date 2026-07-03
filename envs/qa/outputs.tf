# ==========================================
# Database Outputs
# ==========================================
output "dynamodb_table_name" {
  description = "DynamoDB table name"
  value       = module.dynamodb.table_name
}

output "dynamodb_table_arn" {
  description = "DynamoDB table ARN"
  value       = module.dynamodb.table_arn
}

# ==========================================
# Lambda Outputs
# ==========================================
output "lambda_function_name" {
  description = "Lambda function name"
  value       = module.lambda.lambda_function_name
}

output "lambda_function_arn" {
  description = "Lambda function ARN"
  value       = module.lambda.lambda_function_arn
}

# ==========================================
# API Gateway Outputs
# ==========================================
output "api_endpoint" {
  description = "API Gateway endpoint URL"
  value       = module.apigateway.api_endpoint
}

output "api_id" {
  description = "API Gateway ID"
  value       = module.apigateway.api_id
}

# ==========================================
# S3 Outputs
# ==========================================
output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = module.s3.bucket_name
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = module.s3.bucket_arn
}

# ==========================================
# CloudFront Outputs
# ==========================================
output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = module.cloudfront.distribution_id
}

output "cloudfront_distribution_domain" {
  description = "CloudFront distribution domain name"
  value       = module.cloudfront.distribution_domain_name
}

output "cloudfront_status" {
  description = "CloudFront distribution status"
  value       = module.cloudfront.distribution_status
}

# ==========================================
# Route 53 Outputs
# ==========================================
output "root_domain_fqdn" {
  description = "Root domain FQDN"
  value       = module.route53.root_domain_fqdn
}

output "resume_domain_fqdn" {
  description = "Resume subdomain FQDN"
  value       = module.route53.resume_domain_fqdn
}

# ==========================================
# Website URLs (Most Important!)
# ==========================================
output "website_root_url" {
  description = "Root website URL"
  value       = "https://${module.route53.root_domain_fqdn}"
}

output "website_resume_url" {
  description = "Resume website URL"
  value       = "https://${module.route53.resume_domain_fqdn}"
}

# ==========================================
# API URLs
# ==========================================
output "api_health_endpoint" {
  description = "API health check endpoint"
  value       = "${module.apigateway.api_endpoint}health"
}

output "api_users_endpoint" {
  description = "API users endpoint (GET all users)"
  value       = "${module.apigateway.api_endpoint}users"
}

output "api_user_endpoint" {
  description = "API user endpoint (GET/POST/PUT/DELETE single user)"
  value       = "${module.apigateway.api_endpoint}user"
}

# ==========================================
# Environment Info
# ==========================================
output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "aws_region" {
  description = "AWS region"
  value       = var.aws_region
}

output "aws_account_id" {
  description = "AWS account ID"
  value       = data.aws_caller_identity.current.account_id
}

# ==========================================
# Summary
# ==========================================
output "deployment_summary" {
  description = "Deployment summary"
  value = {
    website           = "https://${module.route53.root_domain_fqdn}"
    resume_site       = "https://${module.route53.resume_domain_fqdn}"
    api_endpoint      = module.apigateway.api_endpoint
    cloudfront_domain = module.cloudfront.distribution_domain_name
    dynamodb_table    = module.dynamodb.table_name
    lambda_function   = module.lambda.lambda_function_name
    environment       = var.environment
    region            = var.aws_region
  }
}
