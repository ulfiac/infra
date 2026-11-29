include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "component" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_components/codebuild_vpc.hcl"
}

dependency "log_bucket" {
  config_path = "../log_bucket"
  mock_outputs = {
    log_bucket_arn = "arn:aws:s3:::logs-${include.root.locals.merged_vars.aws_account_id}-${include.root.locals.merged_vars.aws_region}"
  }
}

inputs = {
  azs             = ["us-east-2a", "us-east-2b", "us-east-2c"]
  log_bucket_arn  = dependency.log_bucket.outputs.log_bucket_arn
  name_prefix     = "codebuild-runner"
  private_subnets = ["10.100.1.0/24", "10.100.2.0/24", "10.100.3.0/24"]
  public_subnets  = ["10.100.101.0/24", "10.100.102.0/24", "10.100.103.0/24"]
  vpc_cidr        = "10.100.0.0/16"
}
