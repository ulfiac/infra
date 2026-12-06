include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "component" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_units/eks_runner.hcl"
}

dependency "eks_vpc" {
  config_path = "../eks_vpc"
  mock_outputs = {
    private_subnet_ids = ["subnet-12345678", "subnet-87654321"]
    vpc_id             = "vpc-00000000"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "plan", "show", "destroy"]
}

inputs = {
  private_subnet_ids = dependency.eks_vpc.outputs.private_subnet_ids
  vpc_id             = dependency.eks_vpc.outputs.vpc_id
}
