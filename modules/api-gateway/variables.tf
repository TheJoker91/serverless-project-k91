variable "api_name" {
  description = "Name of the REST API"
  type        = string
  default     = "application-api"
}

variable "stage_name" {
  description = "Stage name for the API deployment (e.g., dev, qa, prod)"
  type        = string
  default     = "dev"
}

variable "lambda_invoke_arn" {
  description = "Invoke ARN of the Lambda function to integrate with"
  type        = string
}

variable "lambda_function_name" {
  description = "Name of the Lambda function for permissions"
  type        = string
}

variable "tags" {
  description = "Tags to apply to API Gateway resources"
  type        = map(string)
  default     = {}
}
