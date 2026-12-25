resource "grafana_oncall_integration" "aws_sns" {
  name = local.name_grafana_oncall_integration
  type = "amazon_sns"

  default_route {
    escalation_chain_id = grafana_oncall_escalation_chain.sns_alerts.id
  }
}
