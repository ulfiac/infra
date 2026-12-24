generate "provider_grafana_irm" {
  path      = "provider_grafana_irm.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "grafana" {
  auth                = var.grafana_service_account_token
  oncall_access_token = var.grafana_oncall_token
  url                 = var.grafana_url
}
EOF
}
