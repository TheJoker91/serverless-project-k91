# Dev Environment - User Registration API with Serverless Architecture

This is the **root module** for the dev environment. It orchestrates all infrastructure modules to deploy a complete serverless user registration API with static website hosting.

## Architecture Overview

```
Frontend (S3) → CloudFront (CDN) → Route 53 (DNS)
                                   ↓
API Gateway → Lambda → DynamoDB
```

## Prerequisites

1. AWS Account with appropriate permissions
2. Terraform >= 1.0
3. AWS CLI configured with credentials
4. ACM Certificate already created (or update `acm_certificate_arn`)
5. Route 53 Hosted Zone for your domain

## Files in This Directory

- `provider.tf` - AWS provider configuration
- `locals.tf` - Local variables and common tags
- `main.tf` - Module calls and resource definitions
- `variables.tf` - Input variables
- `terraform.tfvars` - Variable values
- `outputs.tf` - Output values

## Modules Used

1. **DynamoDB** - User database
2. **IAM** - Lambda execution role and policies
3. **Lambda** - CRUD API backend
4. **API Gateway** - REST API endpoint
5. **S3** - Static website hosting
6. **CloudFront** - CDN distribution with OAC
7. **Route 53** - DNS with custom domains (logpose.online, resume.logpose.online)

## Quick Start

### 1. Initialize Terraform

```bash
cd envs/dev
terraform init
```

### 2. Validate Configuration

```bash
terraform validate
```

### 3. Plan Deployment

```bash
terraform plan
```

### 4. Apply Infrastructure

```bash
terraform apply
```

Review the plan and type `yes` to confirm.

## Outputs

After successful deployment, Terraform will display:

```
website_root_url = https://logpose.online
website_resume_url = https://resume.logpose.online
api_endpoint = https://abc123.execute-api.us-east-1.amazonaws.com/dev
cloudfront_distribution_id = d123456789abc
dynamodb_table_name = userserverless-dev
lambda_function_name = serverless-lambda-dev
```

## Important Notes

### CloudFront Certificate Update

The root module includes a custom CloudFront resource that:
- Uses your ACM certificate for HTTPS
- Configures domain aliases (logpose.online, resume.logpose.online)
- Maintains all cache behaviors and OAC from the module

This is necessary because Terraform's CloudFront module doesn't directly support certain certificate configurations.

### DNS Propagation

After applying, DNS records are created in Route 53. They should be active immediately, but full propagation may take a few minutes.

### Lambda Code

Lambda function code is located at:
```
modules/lambda/
├── lambda_function.py
└── custom_encoder.py
```

These files are automatically zipped and deployed by Terraform.

## Testing

### Test API Health

```bash
curl https://your-api-endpoint/health
```

### Test API Endpoints

```bash
# Get all users
curl https://your-api-endpoint/users

# Create user
curl -X POST https://your-api-endpoint/user \
  -H "Content-Type: application/json" \
  -d '{"id":"1","fname":"John","lname":"Doe","username":"johndoe","email":"john@example.com","avatar":"url"}'

# Get user
curl https://your-api-endpoint/user?id=1

# Update user
curl -X PUT https://your-api-endpoint/user \
  -H "Content-Type: application/json" \
  -d '{"id":"1","fname":"Jane","lname":"Doe","username":"janedoe","email":"jane@example.com","avatar":"url"}'

# Delete user
curl -X DELETE https://your-api-endpoint/user \
  -H "Content-Type: application/json" \
  -d '{"id":"1"}'
```

### Test Website

Visit:
- https://logpose.online
- https://resume.logpose.online

## Deployment Variables

Edit `terraform.tfvars` to customize:

| Variable | Description | Default |
|----------|-------------|---------|
| `aws_region` | AWS region | us-east-1 |
| `environment` | Environment name | dev |
| `project_name` | Project name for tags | UserRegistrationAPI |
| `dynamodb_table_name` | DynamoDB table | userserverless |
| `lambda_runtime` | Python version | python3.12 |
| `lambda_memory_size` | Lambda RAM in MB | 500 |
| `lambda_timeout` | Lambda timeout in seconds | 60 |
| `cloudfront_default_ttl` | Cache time (default) | 3600 (1 hour) |
| `cloudfront_max_ttl` | Cache time (max) | 86400 (1 day) |
| `domain_name` | Your domain | logpose.online |
| `acm_certificate_arn` | ACM certificate ARN | (required) |
| `route53_zone_id` | Route 53 zone ID | (required) |

## Troubleshooting

### CloudFront Status: Deploying

CloudFront distribution can take 10-15 minutes to fully deploy. Check status:

```bash
terraform output cloudfront_status
```

### DNS Not Resolving

1. Verify Route 53 records were created:
   ```bash
   terraform output root_domain_fqdn
   terraform output resume_domain_fqdn
   ```

2. Check DNS propagation:
   ```bash
   nslookup logpose.online
   nslookup resume.logpose.online
   ```

### Lambda Function Not Running

Check CloudWatch logs:
```bash
aws logs tail /aws/lambda/serverless-lambda-dev --follow
```

### S3 Bucket Permission Error

The OAC bucket policy is automatically applied. If you get 403 errors:
1. Wait a minute for policy to propagate
2. Check OAC is properly configured in CloudFront

## Cleanup

To destroy all resources:

```bash
terraform destroy
```

⚠️ **Warning:** This will delete:
- DynamoDB table and all data
- Lambda functions
- S3 bucket
- CloudFront distribution
- Route 53 records

## References

- [AWS Lambda Documentation](https://docs.aws.amazon.com/lambda/)
- [API Gateway Documentation](https://docs.aws.amazon.com/apigateway/)
- [DynamoDB Documentation](https://docs.aws.amazon.com/dynamodb/)
- [CloudFront Documentation](https://docs.aws.amazon.com/cloudfront/)
- [Route 53 Documentation](https://docs.aws.amazon.com/route53/)