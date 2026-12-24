# tflint-ignore: terraform_unused_declarations
variable "grafana_oncall_token" {
  description = "The OnCall API token for Grafana"
  type        = string
}

# tflint-ignore: terraform_unused_declarations
variable "grafana_service_account_token" {
  description = "The service account token for Grafana"
  type        = string
}

# tflint-ignore: terraform_unused_declarations
variable "grafana_url" {
  description = "The URL of the Grafana instance"
  type        = string
}

variable "grafana_username" {
  description = "The username for Grafana"
  type        = string
}
