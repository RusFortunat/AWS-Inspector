variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "backend_bucket_name" {
  description = "S3 bucket name for storing Terraform state"
  type        = string
  default     = "my-terraform-state-bucket-{account_id}-eu-central-1-an"
}

variable "project_name" {
  description = "Name prefix applied to all resources"
  type        = string
  default     = "aws-mcp-inspector"
}

variable "stage_name" {
  description = "API Gateway deployment stage name"
  type        = string
  default     = "prod"
}

variable "throttle_rate_limit" {
  description = "Steady-state request rate limit (req/sec) for the usage plan"
  type        = number
  default     = 10
}

variable "throttle_burst_limit" {
  description = "Burst capacity for the usage plan"
  type        = number
  default     = 20
}

variable "monthly_quota" {
  description = "Monthly request quota for the usage plan"
  type        = number
  default     = 5000
}
