variable "athena_database_name" {
  description = "The name of the Athena database where the table for CloudTrail logs will be created."
  type        = string
}

variable "aws_account_email" {
  description = "The email address for Cloudwatch alarm notifications via SNS."
  type        = string
  sensitive   = true
}

variable "grafana_sns_integration_endpoint" {
  description = "The Grafana integration endpoint for AWS SNS."
  type        = string
  sensitive   = true
}

variable "log_bucket_name" {
  description = "The name of the S3 bucket to store CloudTrail logs."
  type        = string
}

