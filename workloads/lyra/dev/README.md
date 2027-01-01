lyra monitoring on flowtify dev. prometheus stays internal. grafana is public and needs a password.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.12 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_terraform"></a> [terraform](#provider\_terraform) | n/a |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_container_app_environment_id"></a> [container\_app\_environment\_id](#input\_container\_app\_environment\_id) | flowtify dev container app environment id. empty reads it from flowtify dev state. tests pass a dummy id | `string` | `""` | no |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the monitoring apps are charged to | `string` | `"portfolio"` | no |
| <a name="input_grafana_admin_password"></a> [grafana\_admin\_password](#input\_grafana\_admin\_password) | grafana admin password. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_grafana_image"></a> [grafana\_image](#input\_grafana\_image) | grafana image pinned by digest | `string` | `"ghcr.io/jasrmg/lyra-grafana@sha256:e60fcfa1f1c9308b89e3cd5522c8de40898c89388e56f0c13e7deb9a9c2499d9"` | no |
| <a name="input_location"></a> [location](#input\_location) | azure region for the monitoring apps | `string` | `"southeastasia"` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the monitoring apps | `string` | `"jasrmg"` | no |
| <a name="input_prometheus_image"></a> [prometheus\_image](#input\_prometheus\_image) | prometheus image pinned by digest | `string` | `"ghcr.io/jasrmg/lyra-prometheus@sha256:8f2ef61d35031c176a155d1af6d7c59d895adcf742d3db5a05b6f4ad2be715ca"` | no |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | flowtify dev resource group id. empty reads it from flowtify dev state. tests pass a dummy id | `string` | `""` | no |
| <a name="input_state_container"></a> [state\_container](#input\_state\_container) | blob container that holds terraform state | `string` | `"tfstate"` | no |
| <a name="input_state_resource_group"></a> [state\_resource\_group](#input\_state\_resource\_group) | resource group of the terraform state storage account | `string` | `""` | no |
| <a name="input_state_storage_account"></a> [state\_storage\_account](#input\_state\_storage\_account) | storage account that holds terraform state | `string` | `""` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_grafana_name"></a> [grafana\_name](#output\_grafana\_name) | name of the public grafana app |
| <a name="output_grafana_url"></a> [grafana\_url](#output\_grafana\_url) | https url of grafana |
| <a name="output_prometheus_name"></a> [prometheus\_name](#output\_prometheus\_name) | name of the internal prometheus app |
| <a name="output_prometheus_url"></a> [prometheus\_url](#output\_prometheus\_url) | internal https url of prometheus |
<!-- END_TF_DOCS -->