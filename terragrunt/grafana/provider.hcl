locals {
  grafana_oncall_token          = get_env("TG_VAR_GRAFANA_ONCALL_TOKEN")
  grafana_service_account_token = get_env("TG_VAR_GRAFANA_SERVICE_ACCOUNT_TOKEN")
  grafana_url                   = get_env("TG_VAR_GRAFANA_URL")
  grafana_username              = get_env("TG_VAR_GRAFANA_USERNAME")
  providers                     = ["grafana"]
}
