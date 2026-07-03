output "lambda_function_arn" {
  description = "ARN of the Lambda function"
  value       = aws_lambda_function.serverless_api.arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function"
  value       = aws_lambda_function.serverless_api.function_name
}

output "lambda_function_invoke_arn" {
  description = "Invoke ARN of the Lambda function (for API Gateway)"
  value       = aws_lambda_function.serverless_api.invoke_arn
}

output "lambda_role_arn" {
  description = "IAM role ARN for the Lambda function"
  value       = aws_lambda_function.serverless_api.role
}
