# is this the right place for data source to be called?
data "aws_caller_identity" "current" {}

output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "api_invoke_url" {
  description = "Base invoke URL for the MCP API Gateway stage"
  value       = aws_api_gateway_stage.mcp_stage.invoke_url
}

output "api_key_id" {
  description = "API key ID (retrieve the value with: aws apigateway get-api-key --api-key <id> --include-value --query value --output text)"
  value       = aws_api_gateway_api_key.mcp_api_key.id
}

output "lambda_function_name" {
  description = "Name of the deployed Lambda function"
  value       = aws_lambda_function.mcp_server.function_name
}

output "lambda_execution_role_arn" {
  description = "ARN of the Lambda execution role"
  value       = aws_iam_role.mcp_lambda_exec.arn
}
