# codebuild_runner

Terraform module to create Codebuild projects to be used as GitHub self-hosted runners.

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

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_cloudwatch_log_group.runner](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/cloudwatch_log_group) | resource |
| [aws_codebuild_project.runner](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/codebuild_project) | resource |
| [aws_codebuild_webhook.runner](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/codebuild_webhook) | resource |
| [aws_iam_policy.runner_service_role](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_policy) | resource |
| [aws_iam_policy.runner_service_role_eks](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_policy) | resource |
| [aws_iam_policy.runner_service_role_terraform_state](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_policy) | resource |
| [aws_iam_role.runner_service_role](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.runner_service_role](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.runner_service_role_ecr](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.runner_service_role_eks](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.runner_service_role_terraform_state](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/iam_role_policy_attachment) | resource |
| [aws_security_group.runner](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/security_group) | resource |
| [aws_vpc_security_group_egress_rule.runner_egress](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/resources/vpc_security_group_egress_rule) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/caller_identity) | data source |
| [aws_codestarconnections_connection.github](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/codestarconnections_connection) | data source |
| [aws_iam_policy.amazon_ec2_container_registry_read_only](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/iam_policy) | data source |
| [aws_iam_policy_document.runner_assume_role](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.runner_service_role](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.runner_service_role_eks](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.runner_service_role_terraform_state](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/iam_policy_document) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/region) | data source |
| [aws_s3_bucket.terraform_state](https://registry.terraform.io/providers/hashicorp/aws/6.73.0/docs/data-sources/s3_bucket) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| image | The Docker image used by the CodeBuild runner | `string` | `"ghcr.io/ulfiac/terra-runner:1.2.2@sha256:e7f67b9188b637cba858f18ce070fc1a1cc4d96b41ae6c78ca260b32251da825"` | no |
| private\_subnet\_ids | List of private subnet IDs | `list(string)` | n/a | yes |
| vpc\_id | ID of the VPC | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->

## Updating This README

Run the following command to update the inputs & outputs documentation:

```shell
terraform-docs markdown . --anchor=false --output-file=README.md
```
