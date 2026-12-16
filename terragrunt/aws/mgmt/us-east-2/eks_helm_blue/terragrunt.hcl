include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

include "provider_helm" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_providers/helm.hcl"
}

include "unit" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_units/eks_helm.hcl"
}

dependency "eks_cluster_blue" {
  config_path = "../eks_cluster_blue"
  mock_outputs = {
    eks_cluster_name = "eks-placeholder"
  }
  mock_outputs_allowed_terraform_commands = ["validate", "show"]
}

inputs = {
  eks_cluster_name = dependency.eks_cluster_blue.outputs.eks_cluster_name
}
