locals {
  aws_region = data.aws_region.current.region

  iam_role_arns_cluster_admin = setunion(
    var.cluster_admin_role_arns,
    [for role in data.aws_iam_role.cluster_admin : role.arn],
  )

  name_eks_cluster                                       = "eks-${var.eks_cluster_name}-${local.aws_region}"
  name_iam_policy_eks_addon_cert_manager                 = "eks-${var.eks_cluster_name}-${local.aws_region}-addon-cert-manager"
  name_iam_role_eks_addon_cert_manager                   = "eks-${var.eks_cluster_name}-${local.aws_region}-addon-cert-manager"
  name_iam_role_eks_addon_cloudwatch_observability_agent = "eks-${var.eks_cluster_name}-${local.aws_region}-addon-cloudwatch-agent"
  name_iam_role_eks_addon_ebs_csi_driver                 = "eks-${var.eks_cluster_name}-${local.aws_region}-addon-ebs-csi-driver"
  name_iam_role_eks_addon_vpc_cni                        = "eks-${var.eks_cluster_name}-${local.aws_region}-addon-vpc-cni"
  name_iam_role_eks_cluster                              = "eks-${var.eks_cluster_name}-${local.aws_region}-cluster"
  name_iam_role_eks_node_group                           = "eks-${var.eks_cluster_name}-${local.aws_region}-node-group"
  name_vpc_security_group_https_from_eks_runner          = "eks-${var.eks_cluster_name}-${local.aws_region}-https-from-eks-runner-to-eks-cluster"

  version_eks_addon_cert_manager                   = lookup(var.versions, "eks_addon_cert_manager", data.aws_eks_addon_version.cert_manager_latest.version)
  version_eks_addon_cloudwatch_observability_agent = lookup(var.versions, "eks_addon_cloudwatch_observability_agent", data.aws_eks_addon_version.cloudwatch_observability_agent_latest.version)
  version_eks_addon_coredns                        = lookup(var.versions, "eks_addon_coredns", data.aws_eks_addon_version.coredns_latest.version)
  version_eks_addon_ebs_csi_driver                 = lookup(var.versions, "eks_addon_ebs_csi_driver", data.aws_eks_addon_version.ebs_csi_driver_latest.version)
  version_eks_addon_kube_proxy                     = lookup(var.versions, "eks_addon_kube_proxy", data.aws_eks_addon_version.kube_proxy_latest.version)
  # version_eks_addon_metrics_server                 = lookup(var.versions, "eks_addon_metrics_server", data.aws_eks_addon_version.metrics_server_latest.version)
  version_eks_addon_node_monitoring_agent = lookup(var.versions, "eks_addon_node_monitoring_agent", data.aws_eks_addon_version.node_monitoring_agent_latest.version)
  version_eks_addon_pod_identity          = lookup(var.versions, "eks_addon_pod_identity", data.aws_eks_addon_version.pod_identity_latest.version)
  version_eks_addon_vpc_cni               = lookup(var.versions, "eks_addon_vpc_cni", data.aws_eks_addon_version.vpc_cni_latest.version)
  version_eks_cluster                     = lookup(var.versions, "eks_cluster", data.aws_eks_cluster_versions.default.cluster_versions[0].cluster_version)
  version_eks_node_group                  = lookup(var.versions, "eks_node_group", aws_eks_cluster.eks.version)
}
