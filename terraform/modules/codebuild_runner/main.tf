locals {
  aws_account_id = data.aws_caller_identity.current.account_id
  aws_region     = data.aws_region.current.region

  name_codebuild_project                       = "runner-${local.aws_region}"
  name_iam_policy_service_role                 = "runner-service-role-${local.aws_region}"
  name_iam_policy_service_role_eks             = "runner-service-role-${local.aws_region}-eks"
  name_iam_policy_service_role_terraform_state = "runner-service-role-${local.aws_region}-terraform-state"
  name_iam_role_service_role                   = "runner-service-role-${local.aws_region}"
  name_vpc_security_group                      = "runner-${local.aws_region}"
}
