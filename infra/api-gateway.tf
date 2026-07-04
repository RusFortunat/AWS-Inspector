resource "aws_api_gateway_rest_api" "mcp_api" {
  name        = "${var.project_name}-api"
  description = "Front door for the AWS MCP Inspector Lambda"
}

resource "aws_api_gateway_api_key" "mcp_api_key" {
  name = "${var.project_name}-key"
}

# for me not to be forced into slavery -- make this as restrictive as possible
resource "aws_api_gateway_usage_plan" "mcp_usage_plan" {
  name = "${var.project_name}-usage-plan"

  api_stages {
    api_id = aws_api_gateway_rest_api.mcp_api.id
    stage  = aws_api_gateway_stage.mcp_stage.stage_name
  }

  throttle_settings {
    rate_limit  = var.throttle_rate_limit
    burst_limit = var.throttle_burst_limit
  }

  quota_settings {
    limit  = var.monthly_quota
    period = "MONTH"
  }
}