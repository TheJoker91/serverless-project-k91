variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (dev, qa, prod)"
  type        = string
  default     = "prod"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "UserRegistrationAPI"
}

# ==========================================
# DynamoDB Variables
# ==========================================
variable "dynamodb_table_name" {
  description = "DynamoDB table name"
  type        = string
  default     = "userserverless"
}

# ==========================================
# IAM Variables
# ==========================================
variable "lambda_role_name" {
  description = "IAM role name for Lambda"
  type        = string
  default     = "serverlessapi-role"
}

# ==========================================
# Lambda Variables
# ==========================================
variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
  default     = "serverless-lambda"
}

variable "lambda_runtime" {
  description = "Lambda runtime"
  type        = string
  default     = "python3.12"
}

variable "lambda_memory_size" {
  description = "Lambda memory in MB"
  type        = number
  default     = 500
}

variable "lambda_timeout" {
  description = "Lambda timeout in seconds"
  type        = number
  default     = 60
}

# ==========================================
# API Gateway Variables
# ==========================================
variable "api_name" {
  description = "API Gateway name"
  type        = string
  default     = "application-api"
}

# ==========================================
# S3 Variables
# ==========================================
variable "s3_bucket_name" {
  description = "S3 bucket name (prefix)"
  type        = string
  default     = "logpose-frontend"
}

variable "s3_index_document" {
  description = "S3 index document"
  type        = string
  default     = "index.html"
}

variable "s3_error_document" {
  description = "S3 error document"
  type        = string
  default     = "index.html"
}

# ==========================================
# CloudFront Variables
# ==========================================
variable "cloudfront_oac_name" {
  description = "CloudFront OAC name"
  type        = string
  default     = "s3-oac"
}

variable "cloudfront_default_ttl" {
  description = "CloudFront default TTL in seconds"
  type        = number
  default     = 3600
}

variable "cloudfront_max_ttl" {
  description = "CloudFront max TTL in seconds"
  type        = number
  default     = 86400
}

variable "acm_certificate_arn" {
  description = "ACM Certificate ARN for HTTPS"
  type        = string
  default     = "arn:aws:acm:us-east-1:686831565701:certificate/3cdea6ef-964e-4e30-b51e-2749786c1298"
}

# ==========================================
# Route 53 Variables
# ==========================================
variable "domain_name" {
  description = "Domain name (e.g., logpose.online)"
  type        = string
  default     = "logpose.online"
}

variable "route53_zone_id" {
  description = "Route 53 Hosted Zone ID"
  type        = string
  default     = "Z0159444RKEGXSCD8OG9"
}
