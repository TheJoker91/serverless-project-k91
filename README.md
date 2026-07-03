# Serverless User Registration API

Terraform-managed serverless web application: a static frontend (S3 + CloudFront) backed by a REST API (API Gateway + Lambda + DynamoDB), deployed independently across three environments — **dev**, **qa**, and **prod** — each with its own AWS resources and custom domain.

## Architecture

```
Frontend (S3, private) → CloudFront (CDN + OAC) → Route 53 (DNS)
                                                  ↓
                                    API Gateway → Lambda → DynamoDB
```

- The S3 bucket blocks all public access; CloudFront reaches it via an Origin Access Control (OAC), authorized by a bucket policy scoped to that distribution's ARN.
- API Gateway exposes `health`, `users`, and `user` (GET/POST/PUT/DELETE) resources, proxying to a single Lambda function.
- Lambda reads/writes user records in DynamoDB.
- Route 53 points the environment's domain aliases at the CloudFront distribution.

## Repository Structure

```
envs/
  dev/    # root module for the dev environment
  qa/     # root module for the qa environment
  prod/   # root module for the prod environment
modules/
  s3/            # static site bucket (versioned, encrypted, public access blocked)
  cloudfront/    # CDN distribution, OAC, and S3 bucket policy
  route53/       # DNS records for the site and resume subdomain
  dynamodb/      # user table
  iam/           # Lambda execution role/policy
  lambda/        # CRUD API backend (lambda_function.py, custom_encoder.py)
  api-gateway/   # REST API, resources, methods, deployment/stage
```

Each `envs/<name>` directory is a self-contained root module (own state, own `terraform.tfvars`) that wires the shared `modules/*` together with environment-specific naming, domain aliases, and the `environment` local used to suffix resource names (e.g. `serverless-lambda-dev`, `userserverless-qa`, `logpose-frontend-...-prod-<account_id>`).

## Environments

| Env | Website | Resume site | API stage |
|-----|---------|-------------|-----------|
| dev | https://dev.logpose.online | https://resume-dev.logpose.online | `/dev` |
| qa | https://qa.logpose.online | https://resume-qa.logpose.online | `/qa` |
| prod | https://logpose.online | https://resume.logpose.online | `/prod` |

All resources for all three environments live in **us-east-1**.

## Prerequisites

1. AWS account with appropriate permissions, credentials configured for the AWS CLI/Terraform.
2. Terraform >= 1.0.
3. An ACM certificate for the domain, issued in **us-east-1** (required by CloudFront), referenced via `acm_certificate_arn`.
4. A Route 53 hosted zone for the domain, referenced via `route53_zone_id`.

## Quick Start

Each environment is applied independently from its own directory:

```bash
cd envs/dev   # or envs/qa, envs/prod
terraform init
terraform plan
terraform apply
```

A fix or config change generally needs to be applied to `dev` first, verified, then repeated in `qa` and `prod`.

## Frontend Deployment

Terraform provisions the S3 bucket and CloudFront distribution, but does **not** upload the static site files (`index.html`, `index.js`, `index.css`, `style.css`) — those are pushed manually per environment:

```bash
aws s3 cp index.html s3://<bucket-name>/index.html --content-type "text/html"
aws s3 cp index.js   s3://<bucket-name>/index.js   --content-type "application/javascript"
aws s3 cp index.css  s3://<bucket-name>/index.css  --content-type "text/css"
aws s3 cp style.css  s3://<bucket-name>/style.css  --content-type "text/css"
```

`index.js` hardcodes an `api_root` pointing at that environment's API Gateway invoke URL (from `terraform output api_endpoint`, with a trailing `/`) — this **must** be updated per environment; copying dev's file as-is to qa/prod (or vice versa) will point the frontend at the wrong API.

After uploading, CloudFront may keep serving a previously cached version for up to `cloudfront_default_ttl` (1 hour by default). To force it to pick up new content immediately:

```bash
aws cloudfront create-invalidation --distribution-id <dist-id> --paths "/index.js" "/index.html"
```

## Key Variables

Set per environment in `envs/<name>/terraform.tfvars`:

| Variable | Description | Default |
|----------|-------------|---------|
| `aws_region` | AWS region | us-east-1 |
| `environment` | Environment name (dev/qa/prod) | — |
| `project_name` | Project name for tags | UserRegistrationAPI |
| `dynamodb_table_name` | DynamoDB table name prefix | userserverless |
| `lambda_runtime` | Python runtime | python3.12 |
| `lambda_memory_size` | Lambda memory (MB) | 500 |
| `lambda_timeout` | Lambda timeout (s) | 60 |
| `s3_bucket_name` | S3 bucket name prefix | logpose-frontend |
| `cloudfront_default_ttl` / `cloudfront_max_ttl` | CDN cache TTLs (s) | 3600 / 86400 |
| `acm_certificate_arn` | ACM cert ARN (us-east-1) | — |
| `domain_name` | Root domain | logpose.online |
| `route53_zone_id` | Route 53 hosted zone ID | — |

## Testing the API

```bash
API=$(terraform output -raw api_endpoint)   # e.g. https://xxx.execute-api.us-east-1.amazonaws.com/dev

curl "$API/health"
curl "$API/users"
curl -X POST "$API/user" -H "Content-Type: application/json" \
  -d '{"id":"1","fname":"John","lname":"Doe","username":"johndoe","email":"john@example.com","avatar":"url"}'
curl "$API/user?id=1"
curl -X PUT "$API/user" -H "Content-Type: application/json" \
  -d '{"id":"1","fname":"Jane","lname":"Doe","username":"janedoe","email":"jane@example.com","avatar":"url"}'
curl -X DELETE "$API/user" -H "Content-Type: application/json" -d '{"id":"1"}'
```

## Troubleshooting

**Browser shows `AccessDenied` / an XML error for the website** — the bucket policy and OAC are almost certainly fine; S3 returns `AccessDenied` (not 404) for a missing object under OAC. Check whether the bucket actually has objects uploaded (see [Frontend Deployment](#frontend-deployment)).

**Site loads but table is stuck on "Loading…" / create/edit doesn't work** — check the browser's Network tab for the request URL being called from `index.js`. If it points at the wrong region/API, either the wrong file was deployed, or the browser/CloudFront is serving a stale cached copy — invalidate CloudFront and hard-refresh.

**`terraform destroy` fails with `BucketNotEmpty`** — the S3 bucket has versioning enabled and no `force_destroy`. Empty all object versions and delete markers before destroying:

```bash
aws s3api list-object-versions --bucket <bucket-name> \
  --query '{Objects: Versions[].{Key:Key,VersionId:VersionId}}' > versions.json
aws s3api delete-objects --bucket <bucket-name> --delete file://versions.json
# repeat with DeleteMarkers[] if any exist
```

**CloudFront distribution stuck "Deploying"** — normal, can take 10–15 minutes: `terraform output cloudfront_status`.

**Lambda errors** — check CloudWatch Logs: `aws logs tail /aws/lambda/serverless-lambda-<env> --follow`.

## Cleanup

```bash
cd envs/<name>
terraform destroy
```

⚠️ This deletes the DynamoDB table (and all its data), Lambda function, S3 bucket, CloudFront distribution, and Route 53 records for that environment. Empty the S3 bucket first if versioning causes `BucketNotEmpty` (see Troubleshooting).
