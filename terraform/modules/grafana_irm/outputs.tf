output "grafana_oncall_integration_aws_sns_link" {
  description = "Link to the AWS SNS integration in Grafana OnCall"
  value       = grafana_oncall_integration.aws_sns.link
  sensitive   = true
}
