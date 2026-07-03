variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
  default     = "serverless-lambda"
}

variable "lambda_role_arn" {
  description = "ARN of the IAM role for Lambda execution"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime (Python version)"
  type        = string
  default     = "python3.12"
}

variable "memory_size" {
  description = "Amount of memory in MB allocated to Lambda function"
  type        = number
  default     = 500

  validation {
    condition     = var.memory_size >= 128 && var.memory_size <= 10240
    error_message = "Memory size must be between 128 and 10240 MB."
  }
}

variable "timeout" {
  description = "Timeout in seconds for Lambda function"
  type        = number
  default     = 60

  validation {
    condition     = var.timeout > 0 && var.timeout <= 900
    error_message = "Timeout must be between 1 and 900 seconds."
  }
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table for the Lambda function to access"
  type        = string
}

variable "tags" {
  description = "Tags to apply to Lambda function"
  type        = map(string)
  default     = {}
}
