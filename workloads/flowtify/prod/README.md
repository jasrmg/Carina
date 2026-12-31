flowtify prod request. container apps environment on the platform container-apps subnet.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.12 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |
| <a name="requirement_time"></a> [time](#requirement\_time) | ~> 0.13 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_terraform"></a> [terraform](#provider\_terraform) | n/a |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the workload is charged to | `string` | `"portfolio"` | no |
| <a name="input_location"></a> [location](#input\_location) | azure region for the workload | `string` | `"southeastasia"` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the workload | `string` | `"jasrmg"` | no |
| <a name="input_state_container"></a> [state\_container](#input\_state\_container) | blob container that holds terraform state | `string` | `"tfstate"` | no |
| <a name="input_state_resource_group"></a> [state\_resource\_group](#input\_state\_resource\_group) | resource group of the terraform state storage account | `string` | `""` | no |
| <a name="input_state_storage_account"></a> [state\_storage\_account](#input\_state\_storage\_account) | storage account that holds terraform state | `string` | `""` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | container-apps subnet id. empty reads it from platform state. tests pass a dummy id | `string` | `""` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_container_app_environment_id"></a> [container\_app\_environment\_id](#output\_container\_app\_environment\_id) | resource id of the container app environment |
| <a name="output_container_app_environment_name"></a> [container\_app\_environment\_name](#output\_container\_app\_environment\_name) | name of the container app environment |
| <a name="output_container_app_subnet_id"></a> [container\_app\_subnet\_id](#output\_container\_app\_subnet\_id) | subnet id the container app environment landed in |
| <a name="output_log_analytics_name"></a> [log\_analytics\_name](#output\_log\_analytics\_name) | name of the log analytics workspace |
| <a name="output_resource_group_id"></a> [resource\_group\_id](#output\_resource\_group\_id) | resource id of the workload rg |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | name of the workload rg |
<!-- END_TF_DOCS -->
