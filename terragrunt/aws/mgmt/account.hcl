locals {
  aws_account_email = get_env("TG_VAR_AWS_ACCOUNT_EMAIL")
  aws_account_id    = get_env("TG_VAR_AWS_ACCOUNT_ID")
  aws_account_name  = "mgmt"

  cidr_blocks = {
    codebuild = {
      "cidr"         = "10.100.0.0/16"                   # +4 bits splits cidr into 16 subnets of /20
      "us-east-2"    = cidrsubnet("10.100.0.0/16", 4, 0) # 10.100.0.0/20
      "us-east-1"    = cidrsubnet("10.100.0.0/16", 4, 1) # 10.100.16.0/20
      "ca-central-1" = cidrsubnet("10.100.0.0/16", 4, 2) # 10.100.32.0/20
    }
    eks = {
      "cidr"         = "10.101.0.0/16"                   # +6 bits splits cidr into 64 subnets of /22
      "us-east-2"    = cidrsubnet("10.101.0.0/16", 6, 0) # 10.101.0.0/22
      "us-east-1"    = cidrsubnet("10.101.0.0/16", 6, 1) # 10.101.4.0/22
      "ca-central-1" = cidrsubnet("10.101.0.0/16", 6, 2) # 10.101.8.0/22
    }
  }

  name_admin_role          = "role-switch-admin"
  name_oidc_role_to_assume = get_env("TG_VAR_OIDC_ROLE_TO_ASSUME")
}
