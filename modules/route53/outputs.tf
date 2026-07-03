output "root_domain_fqdn" {
  description = "FQDN of the root domain record"
  value       = aws_route53_record.root_domain.fqdn
}

output "resume_domain_fqdn" {
  description = "FQDN of the resume subdomain record"
  value       = aws_route53_record.resume_domain.fqdn
}

output "root_domain_name" {
  description = "Name of the root domain record"
  value       = aws_route53_record.root_domain.name
}

output "resume_domain_name" {
  description = "Name of the resume domain record"
  value       = aws_route53_record.resume_domain.name
}

output "cloudfront_alias" {
  description = "CloudFront domain that the Route 53 records point to"
  value       = var.cloudfront_domain_name
}
