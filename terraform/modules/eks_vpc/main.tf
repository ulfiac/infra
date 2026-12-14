locals {
  aws_region = data.aws_region.current.region

  azs_first_two = slice(sort(data.aws_availability_zones.available.names), 0, 2)

  cidr_blocks = {
    vpc     = var.vpc_cidr_block
    private = cidrsubnet(var.vpc_cidr_block, 1, 0) # 50% of the VPC CIDR block
    public  = cidrsubnet(var.vpc_cidr_block, 2, 2) # 25% of the VPC CIDR block
    intra   = cidrsubnet(var.vpc_cidr_block, 2, 3) # 25% of the VPC CIDR block
  }

  name_private_subnets = [for az in local.azs_first_two : "${var.name_prefix}-private-${az}"]
  name_public_subnets  = [for az in local.azs_first_two : "${var.name_prefix}-public-${az}"]
  name_intra_subnets   = [for az in local.azs_first_two : "${var.name_prefix}-intra-${az}"]
  name_vpc             = "${var.name_prefix}-${local.aws_region}"
  name_vpc_flow_log    = "${var.name_prefix}-${local.aws_region}"

  subnets = {
    private = cidrsubnets(local.cidr_blocks.private, 1, 1) # split into 2 subnets
    public  = cidrsubnets(local.cidr_blocks.public, 1, 1)  # split into 2 subnets
    intra   = cidrsubnets(local.cidr_blocks.intra, 1, 1)   # split into 2 subnets
  }
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  azs  = local.azs_first_two
  name = local.name_vpc
  cidr = var.vpc_cidr_block

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_support      = true
  enable_dns_hostnames    = true
  map_public_ip_on_launch = false

  private_subnets      = local.subnets.private
  private_subnet_names = local.name_private_subnets
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  public_subnets      = local.subnets.public
  public_subnet_names = local.name_public_subnets
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  intra_subnets      = local.subnets.intra
  intra_subnet_names = local.name_intra_subnets
  intra_subnet_tags  = {}
}

module "vpc_flow_log" {
  source  = "terraform-aws-modules/vpc/aws//modules/flow-log"
  version = "6.9.0"

  name                     = local.name_vpc_flow_log
  log_destination          = "${var.log_bucket_arn}/vpcflow"
  log_destination_type     = "s3"
  max_aggregation_interval = 600   # must be either 60 or 600
  traffic_type             = "ALL" # must be either ACCEPT, REJECT or ALL
  vpc_id                   = module.vpc.vpc_id

  destination_options = {
    file_format                = "parquet"
    hive_compatible_partitions = false
    per_hour_partition         = false
  }
}
