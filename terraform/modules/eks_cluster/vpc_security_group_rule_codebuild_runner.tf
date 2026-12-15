resource "aws_vpc_security_group_ingress_rule" "https_from_eks_runner" {
  security_group_id            = aws_eks_cluster.eks.vpc_config[0].cluster_security_group_id
  referenced_security_group_id = var.eks_runner_security_group_id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
  description                  = "inbound https from the eks codebuild runner to the eks cluster"
}
