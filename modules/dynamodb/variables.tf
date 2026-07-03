variable "table_name" {
  description = "Name of the DynamoDB table"
  type        = string
  default     = "userserverless"
}

variable "partition_key" {
  description = "The partition key for the DynamoDB table"
  type        = string
  default     = "id"
}

variable "billing_mode" {
  description = "Billing mode for DynamoDB (PAY_PER_REQUEST or PROVISIONED)"
  type        = string
  default     = "PAY_PER_REQUEST"

  validation {
    condition     = contains(["PAY_PER_REQUEST", "PROVISIONED"], var.billing_mode)
    error_message = "Billing mode must be either PAY_PER_REQUEST or PROVISIONED."
  }
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
