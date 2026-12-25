resource "grafana_oncall_escalation_chain" "sns_alerts" {
  name = local.name_grafana_escalation_chain
}

resource "grafana_oncall_escalation" "notify_me" {
  escalation_chain_id = grafana_oncall_escalation_chain.sns_alerts.id
  persons_to_notify   = [data.grafana_oncall_user.user.id]
  position            = 0
  type                = "notify_persons"
}
