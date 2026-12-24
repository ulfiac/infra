locals {
  name_grafana_escalation_chain   = "AWS SNS Alerts"
  name_grafana_oncall_integration = "AWS SNS Integration"
}

resource "grafana_oncall_user_notification_rule" "ios_push" {
  user_id  = data.grafana_oncall_user.user.id
  position = 0
  type     = "notify_by_mobile_app"
}

resource "grafana_oncall_escalation_chain" "sns_alerts" {
  name = local.name_grafana_escalation_chain
}

resource "grafana_oncall_escalation" "notify_me" {
  escalation_chain_id = grafana_oncall_escalation_chain.sns_alerts.id
  persons_to_notify   = [data.grafana_oncall_user.user.id]
  position            = 0
  type                = "notify_persons"
}

resource "grafana_oncall_integration" "aws_sns" {
  name = local.name_grafana_oncall_integration
  type = "amazon_sns"

  default_route {
    escalation_chain_id = grafana_oncall_escalation_chain.sns_alerts.id
  }
}
