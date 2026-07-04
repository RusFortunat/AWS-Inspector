# AWS-Inspector
This will be a small pet project, where i will learn how to setup MCP Server in AWS with Terraform and how to use it to inspect AWS account resources, billing costs, and CloudWatch logs. I of course will be consulting AI while in it, as the whole MCP setup with laying out guardrails is all very new to me.

## Architecture draft

MCP client
   │  HTTPS + x-api-key
   ▼
API Gateway (HTTP API)
   │  API key + usage plan (rate limit / quota)
   ▼
Lambda (Node/TS) ── MCP server (Streamable HTTP transport)
   │
   ├─ Cost Explorer API   (ce:GetCostAndUsage, ce:GetCostForecast)
   ├─ CloudWatch API      (DescribeAlarms, GetMetricStatistics)
   ├─ CloudWatch Logs     (StartQuery, GetQueryResults)
   ├─ Resource Groups Tagging API (GetResources)
   └─ EC2 API             (DescribeInstances, DescribeVolumes, DescribeAddresses)