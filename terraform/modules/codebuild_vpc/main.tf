locals {
  aws_region = data.aws_region.current.region

  cidr_blocks = {
    vpc     = var.vpc_cidr_block                   # 10.100.0.0/20
    private = cidrsubnet(var.vpc_cidr_block, 2, 0) # 10.100.0.0/22
    public  = cidrsubnet(var.vpc_cidr_block, 2, 1) # 10.100.4.0/22
    intra   = cidrsubnet(var.vpc_cidr_block, 2, 2) # 10.100.8.0/22
  }

  name_private_subnets = [for az in var.azs : "${var.name_prefix}-private-${az}"]
  name_public_subnets  = [for az in var.azs : "${var.name_prefix}-public-${az}"]
  name_intra_subnets   = [for az in var.azs : "${var.name_prefix}-intra-${az}"]
  name_vpc             = "${var.name_prefix}-${local.aws_region}"
  name_vpc_flow_log    = "${var.name_prefix}-${local.aws_region}"

  subnets = {
    private = cidrsubnets(local.cidr_blocks.private, 2, 2, 2, 2) # split into 4 subnets
    public  = cidrsubnets(local.cidr_blocks.public, 2, 2, 2, 2)  # split into 4 subnets
    intra   = cidrsubnets(local.cidr_blocks.intra, 2, 2, 2, 2)   # split into 4 subnets
  }
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  azs  = var.azs
  name = local.name_vpc
  cidr = var.vpc_cidr_block

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_support      = true
  enable_dns_hostnames    = true
  map_public_ip_on_launch = false

  private_subnets      = slice(local.subnets.private, 0, length(var.azs)) # select first N subnets based on number of AZs
  private_subnet_names = local.name_private_subnets
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  public_subnets      = slice(local.subnets.public, 0, length(var.azs)) # select first N subnets based on number of AZs
  public_subnet_names = local.name_public_subnets
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  intra_subnets      = slice(local.subnets.intra, 0, length(var.azs)) # select first N subnets based on number of AZs
  intra_subnet_names = local.name_intra_subnets
  intra_subnet_tags  = {}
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
