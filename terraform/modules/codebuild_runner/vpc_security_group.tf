resource "aws_security_group" "runner" {
  name        = local.name_vpc_security_group
  description = "codebuild runner in ${local.aws_region}"
  vpc_id      = var.vpc_id

  tags = {
    Name = local.name_vpc_security_group
  }
}

resource "aws_vpc_security_group_egress_rule" "runner_egress" {
  security_group_id = aws_security_group.runner.id

  cidr_ipv4   = "0.0.0.0/0"
  description = "allow outbound"
  ip_protocol = "-1"
}
