variable "aws_account_email" {
  description = "The email address for SNS billing notifications."
  type        = string
  sensitive   = true
}

variable "grafana_sns_integration_endpoint" {
  description = "The Grafana integration endpoint for AWS SNS."
  type        = string
  sensitive   = true
}
