locals {
  aws_region = data.aws_region.current.region

  name_private_subnets = [for az in var.azs : "${var.name_prefix}-private-${az}"]
  name_public_subnets  = [for az in var.azs : "${var.name_prefix}-public-${az}"]
  name_vpc             = "${var.name_prefix}-${local.aws_region}"
  name_vpc_flow_log    = "${var.name_prefix}-${local.aws_region}"
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  name = local.name_vpc
  cidr = var.vpc_cidr

  azs             = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_support      = true
  enable_dns_hostnames    = true
  map_public_ip_on_launch = false

  private_subnet_names = local.name_private_subnets
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  public_subnet_names = local.name_public_subnets
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }
}

module "vpc_flow_log" {
  source  = "terraform-aws-modules/vpc/aws//modules/flow-log"
  version = "6.9.0"

  name                 = local.name_vpc_flow_log
  vpc_id               = module.vpc.vpc_id
  log_destination_type = "s3"

  log_destination = "${var.log_bucket_arn}/vpcflow"

  destination_options = {
    file_format                = "parquet"
    hive_compatible_partitions = false
    per_hour_partition         = false
  }
}
