include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "component" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_components/codebuild_runner.hcl"
}

dependency "codebuild_vpc" {
  config_path = "../codebuild_vpc"
  mock_outputs = {
    private_subnet_ids = ["subnet-12345678", "subnet-87654321"]
    vpc_id             = "vpc-00000000"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan", "show", "destroy"]
}

inputs = {
  private_subnet_ids = dependency.codebuild_vpc.outputs.private_subnet_ids
  vpc_id             = dependency.codebuild_vpc.outputs.vpc_id
}
