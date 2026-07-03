# ==========================================
# STEP 1: DynamoDB Module
# ==========================================
module "dynamodb" {
  source = "../../modules/dynamodb"

  table_name  = "${var.dynamodb_table_name}-${local.environment}"
  common_tags = local.common_tags
}

# ==========================================
# STEP 2: IAM Module
# ==========================================
module "iam" {
  source = "../../modules/iam"

  role_name = "${var.lambda_role_name}-${local.environment}"
  tags      = local.common_tags
}

# ==========================================
# STEP 3: Lambda Module
# ==========================================
module "lambda" {
  source = "../../modules/lambda"

  function_name       = "${var.lambda_function_name}-${local.environment}"
  lambda_role_arn     = module.iam.lambda_role_arn
  runtime             = var.lambda_runtime
  memory_size         = var.lambda_memory_size
  timeout             = var.lambda_timeout
  dynamodb_table_name = module.dynamodb.table_name
  tags                = local.common_tags
}

# ==========================================
# STEP 4: API Gateway Module
# ==========================================
module "apigateway" {
  source = "../../modules/api-gateway"

  api_name             = "${var.api_name}-${local.environment}"
  stage_name           = local.environment
  lambda_invoke_arn    = module.lambda.lambda_function_invoke_arn
  lambda_function_name = module.lambda.lambda_function_name
  tags                 = local.common_tags
}

# ==========================================
# STEP 5: S3 Module
# ==========================================
module "s3" {
  source = "../../modules/s3"

  bucket_name    = "${var.s3_bucket_name}-${local.environment}-${data.aws_caller_identity.current.account_id}"
  index_document = var.s3_index_document
  error_document = var.s3_error_document
  tags           = local.common_tags
}

# ==========================================
# STEP 6: CloudFront Module
# ==========================================
module "cloudfront" {
  source = "../../modules/cloudfront"

  s3_bucket_name                 = module.s3.bucket_name
  s3_bucket_arn                  = module.s3.bucket_arn
  s3_bucket_regional_domain_name = module.s3.bucket_regional_domain_name

  oac_name             = "${var.cloudfront_oac_name}-${local.environment}"
  distribution_comment = "CloudFront distribution for ${var.domain_name}"
  default_ttl          = var.cloudfront_default_ttl
  max_ttl              = var.cloudfront_max_ttl
  acm_certificate_arn  = var.acm_certificate_arn
  aliases              = ["dev.${var.domain_name}", "resume-dev.${var.domain_name}"]
  tags                 = local.common_tags
}

# ==========================================
# STEP 8: Route 53 Module
# ==========================================
module "route53" {
  source = "../../modules/route53"
  
  route53_zone_id        = var.route53_zone_id
  domain_name            = "dev.${var.domain_name}"
  resume_domain_name     = "resume-dev.${var.domain_name}"
  cloudfront_domain_name = module.cloudfront.distribution_domain_name
  cloudfront_zone_id     = "Z2FDTNDATAQYW2"
  
}

# ==========================================
# Data Source: Get Current AWS Account ID
# ==========================================
data "aws_caller_identity" "current" {}
