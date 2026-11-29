data "aws_iam_policy_document" "runner_service_role_eks" {
  statement {
    sid    = "EKSClusterDiscovery"
    effect = "Allow"
    actions = [
      "eks:DescribeCluster",
    ]
    resources = ["arn:aws:eks:*:*:cluster/*"]
  }

  statement {
    sid    = "EKSClusterList"
    effect = "Allow"
    actions = [
      "eks:ListClusters",
    ]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "runner_service_role_eks" {
  name   = local.name_iam_policy_service_role_eks
  policy = data.aws_iam_policy_document.runner_service_role_eks.json
}
