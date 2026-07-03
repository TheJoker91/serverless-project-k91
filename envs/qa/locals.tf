locals {
  environment = var.environment
  project     = var.project_name
  region      = var.aws_region

  common_tags = {
    Environment = local.environment
    Project     = local.project
    ManagedBy   = "Terraform"
  }
}
