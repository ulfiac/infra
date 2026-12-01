locals {
  aws_account_email = get_env("TG_VAR_AWS_ACCOUNT_EMAIL")
  aws_account_id    = get_env("TG_VAR_AWS_ACCOUNT_ID")
  aws_account_name  = "mgmt"

  cidr_blocks = {
    codebuild = {
      "us-east-2"    = cidrsubnet("10.100.0.0/16", 4, 0) # 10.100.0.0/20
      "us-east-1"    = cidrsubnet("10.100.0.0/16", 4, 1) # 10.100.16.0/20
      "ca-central-1" = cidrsubnet("10.100.0.0/16", 4, 2) # 10.100.32.0/20
    }
  }
}
