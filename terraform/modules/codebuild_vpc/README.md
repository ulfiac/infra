# codebuild_vpc

Terraform module to create a VPC for use by CodeBuild projects.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| terraform | 1.17.2 |
| aws | 6.73.0 |

## Providers

| Name | Version |
|------|---------|
| aws | 6.73.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| vpc | terraform-aws-modules/vpc/aws | 6.9.0 |
| vpc\_flow\_log | terraform-aws-modules/vpc/aws//modules/flow-log | 6.9.0 |

## Resources

| Name | Type |
|------|------|
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/region) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| azs | The availability zones for the VPC | `list(string)` | n/a | yes |
| log\_bucket\_arn | ARN of the S3 bucket to store logs | `string` | n/a | yes |
| name\_prefix | The name prefix for the module's resources | `string` | n/a | yes |
| private\_subnets | The private subnets for the VPC | `list(string)` | n/a | yes |
| public\_subnets | The public subnets for the VPC | `list(string)` | n/a | yes |
| vpc\_cidr | The CIDR block for the VPC | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| private\_subnet\_arns | List of ARNs of private subnets |
| private\_subnet\_ids | List of IDs of private subnets |
| public\_subnet\_arns | List of ARNs of public subnets |
| public\_subnet\_ids | List of IDs of public subnets |
| vpc\_id | The ID of the VPC |
<!-- END_TF_DOCS -->

## Updating This README

Run the following command to update the inputs & outputs documentation:

```shell
terraform-docs markdown . --anchor=false --output-file=README.md
```
