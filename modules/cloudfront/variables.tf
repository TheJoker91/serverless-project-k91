variable "s3_bucket_name" {
  description = "Name of the S3 bucket to serve content from"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  type        = string
}

variable "s3_bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket (for origin)"
  type        = string
}

variable "oac_name" {
  description = "Name of the Origin Access Control"
  type        = string
  default     = "s3-oac"
}

variable "origin_id" {
  description = "Origin ID for the CloudFront distribution"
  type        = string
  default     = "myS3Origin"
}

variable "default_root_object" {
  description = "Default root object for the distribution"
  type        = string
  default     = "index.html"
}

variable "distribution_comment" {
  description = "Comment for the CloudFront distribution"
  type        = string
  default     = "CloudFront distribution for website"
}

variable "default_ttl" {
  description = "Default time to live in seconds for cached content"
  type        = number
  default     = 3600 # 1 hour

  validation {
    condition     = var.default_ttl >= 0
    error_message = "Default TTL must be 0 or greater."
  }
}

variable "max_ttl" {
  description = "Maximum time to live in seconds for cached content"
  type        = number
  default     = 86400 # 1 day

  validation {
    condition     = var.max_ttl >= var.default_ttl
    error_message = "Max TTL must be greater than or equal to default TTL."
  }
}

variable "tags" {
  description = "Tags to apply to CloudFront distribution"
  type        = map(string)
  default     = {}
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN for custom domain HTTPS support (must be in us-east-1). Leave empty to use the CloudFront default certificate."
  type        = string
  default     = ""
}

variable "aliases" {
  description = "Alternate domain names (CNAMEs) for the distribution. Requires acm_certificate_arn to be set."
  type        = list(string)
  default     = []
}
