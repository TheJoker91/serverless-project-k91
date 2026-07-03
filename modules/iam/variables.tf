variable "role_name" {
  description = "Name of the IAM role for Lambda execution"
  type        = string
  default     = "serverlessapi-role"
}

variable "tags" {
  description = "Tags to apply to IAM resources"
  type        = map(string)
  default     = {}
}