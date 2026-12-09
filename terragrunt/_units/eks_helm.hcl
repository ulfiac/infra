terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/../terraform/modules/eks_helm"
}

generate "provider_helm" {
  path      = "provider_helm.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
data "aws_eks_cluster" "cluster" {
  name = var.eks_cluster_name
}

ephemeral "aws_eks_cluster_auth" "cluster" {
  name = data.aws_eks_cluster.cluster.name
}

provider "helm" {
  kubernetes = {
    host                   = data.aws_eks_cluster.cluster.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
    token                  = ephemeral.aws_eks_cluster_auth.cluster.token
  }
}
EOF
}

inputs = {}
