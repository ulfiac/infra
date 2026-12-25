resource "grafana_oncall_user_notification_rule" "ios_push" {
  position = 0
  type     = "notify_by_mobile_app"
  user_id  = data.grafana_oncall_user.user.id
}

resource "grafana_oncall_user_notification_rule" "email" {
  position = 1
  type     = "notify_by_email"
  user_id  = data.grafana_oncall_user.user.id
}

resource "grafana_oncall_user_notification_rule" "ios_push_important" {
  important = true
  position  = 0
  type      = "notify_by_mobile_app_critical"
  user_id   = data.grafana_oncall_user.user.id
}

resource "grafana_oncall_user_notification_rule" "email_important" {
  important = true
  position  = 1
  type      = "notify_by_email"
  user_id   = data.grafana_oncall_user.user.id
}
