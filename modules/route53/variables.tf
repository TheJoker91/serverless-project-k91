variable "route53_zone_id" {
  description = "Route 53 Hosted Zone ID for the domain"
  type        = string

  validation {
    condition     = can(regex("^Z[A-Z0-9]{12,32}$", var.route53_zone_id))
    error_message = "Route 53 Zone ID must start with Z followed by alphanumeric characters."
  }
}

variable "domain_name" {
  description = "Domain name (e.g., logpose.online)"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)*$", var.domain_name))
    error_message = "Domain name must be a valid domain format."
  }
}

variable "resume_domain_name" {
  description = "Domain name for the resume subdomain record (e.g., resume.logpose.online)"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)*$", var.resume_domain_name))
    error_message = "Domain name must be a valid domain format."
  }
}

variable "cloudfront_domain_name" {
  description = "CloudFront distribution domain name (e.g., d123456.cloudfront.net)"
  type        = string
}

variable "cloudfront_zone_id" {
  description = "CloudFront zone ID for Route 53 alias records"
  type        = string
  default     = "Z2FDTNDATAQYW2" # Standard CloudFront zone ID for all regions

  validation {
    condition     = var.cloudfront_zone_id == "Z2FDTNDATAQYW2"
    error_message = "CloudFront zone ID should be Z2FDTNDATAQYW2 (standard for all regions)."
  }
}
