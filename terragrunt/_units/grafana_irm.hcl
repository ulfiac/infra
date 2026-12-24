terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/../terraform/modules/grafana_irm"
}

inputs = {}
