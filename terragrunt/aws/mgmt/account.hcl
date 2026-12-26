locals {
  aws_account_email = get_env("TG_VAR_AWS_ACCOUNT_EMAIL")
  aws_account_id    = get_env("TG_VAR_AWS_ACCOUNT_ID")
  aws_account_name  = "mgmt"

  cidr_blocks = {
    eks = {
      "cidr"         = "10.101.0.0/16"                   # +6 bits splits cidr into 64 subnets of /22
      "us-east-2"    = cidrsubnet("10.101.0.0/16", 6, 0) # 10.101.0.0/22
      "us-east-1"    = cidrsubnet("10.101.0.0/16", 6, 1) # 10.101.4.0/22
      "ca-central-1" = cidrsubnet("10.101.0.0/16", 6, 2) # 10.101.8.0/22
    }
  }

  grafana_sns_integration_endpoint = get_env("TG_VAR_GRAFANA_SNS_INTEGRATION_ENDPOINT")

  name_admin_role          = "console-admin"
  name_oidc_role_to_assume = get_env("TG_VAR_OIDC_ROLE_TO_ASSUME")
}
