include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "provider_grafana" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_providers/grafana_irm.hcl"
}


include "unit" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_units/grafana_irm.hcl"
}

inputs = {
  grafana_oncall_token          = include.root.locals.merged_vars.grafana_oncall_token
  grafana_service_account_token = include.root.locals.merged_vars.grafana_service_account_token
  grafana_url                   = include.root.locals.merged_vars.grafana_url
  grafana_username              = include.root.locals.merged_vars.grafana_username
}
