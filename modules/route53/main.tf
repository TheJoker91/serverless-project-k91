# Route 53 A record for root domain (logpose.online)
resource "aws_route53_record" "root_domain" {
  zone_id = var.route53_zone_id
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = var.cloudfront_domain_name
    zone_id                = var.cloudfront_zone_id
    evaluate_target_health = false
  }
}

# Route 53 A record for resume subdomain
resource "aws_route53_record" "resume_domain" {
  zone_id = var.route53_zone_id
  name    = var.resume_domain_name
  type    = "A"

  alias {
    name                   = var.cloudfront_domain_name
    zone_id                = var.cloudfront_zone_id
    evaluate_target_health = false
  }
}
