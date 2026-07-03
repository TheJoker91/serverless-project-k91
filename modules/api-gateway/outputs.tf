output "api_endpoint" {
  description = "The API Gateway endpoint URL"
  value       = aws_api_gateway_stage.serverless_api_stage.invoke_url
}

output "api_id" {
  description = "The REST API ID"
  value       = aws_api_gateway_rest_api.serverless_api.id
}

output "api_name" {
  description = "The REST API name"
  value       = aws_api_gateway_rest_api.serverless_api.name
}

output "api_root_resource_id" {
  description = "The root resource ID of the REST API"
  value       = aws_api_gateway_rest_api.serverless_api.root_resource_id
}

output "api_execution_arn" {
  description = "The execution ARN of the REST API"
  value       = aws_api_gateway_rest_api.serverless_api.execution_arn
}

output "deployment_id" {
  description = "The deployment ID"
  value       = aws_api_gateway_deployment.serverless_api_deployment.id
}

output "stage_name" {
  description = "The stage name"
  value       = aws_api_gateway_stage.serverless_api_stage.stage_name
}
