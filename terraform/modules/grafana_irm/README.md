# grafana

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| terraform | 1.17.3 |
| grafana | 5.3.0 |

## Providers

| Name | Version |
|------|---------|
| grafana | 5.3.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [grafana_oncall_escalation.notify_me](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_escalation) | resource |
| [grafana_oncall_escalation_chain.sns_alerts](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_escalation_chain) | resource |
| [grafana_oncall_integration.aws_sns](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_integration) | resource |
| [grafana_oncall_user_notification_rule.email](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_user_notification_rule) | resource |
| [grafana_oncall_user_notification_rule.email_important](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_user_notification_rule) | resource |
| [grafana_oncall_user_notification_rule.ios_push](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_user_notification_rule) | resource |
| [grafana_oncall_user_notification_rule.ios_push_important](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/resources/oncall_user_notification_rule) | resource |
| [grafana_oncall_user.user](https://registry.terraform.io/providers/grafana/grafana/5.3.0/docs/data-sources/oncall_user) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| grafana\_oncall\_token | The OnCall API token for Grafana | `string` | n/a | yes |
| grafana\_service\_account\_token | The service account token for Grafana | `string` | n/a | yes |
| grafana\_url | The URL of the Grafana instance | `string` | n/a | yes |
| grafana\_username | The username for Grafana | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| grafana\_oncall\_integration\_aws\_sns\_link | Link to the AWS SNS integration in Grafana OnCall |
<!-- END_TF_DOCS -->

## Updating This README

Run the following command to update the inputs & outputs documentation:

```shell
terraform-docs markdown . --anchor=false --output-file=README.md
```
