linux function app with public access off. the private endpoint is a separate module.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.12 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |

## Providers

No providers.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the function app is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the function app belongs to | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the function app | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the function app. becomes the owner tag | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | resource id of the rg that holds the function app | `string` | n/a | yes |
| <a name="input_service_plan_id"></a> [service\_plan\_id](#input\_service\_plan\_id) | resource id of the app service plan | `string` | n/a | yes |
| <a name="input_storage_account_name"></a> [storage\_account\_name](#input\_storage\_account\_name) | name of the storage account the function app uses | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the function app | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | resource id of the function app |
| <a name="output_name"></a> [name](#output\_name) | name of the function app |
| <a name="output_principal_id"></a> [principal\_id](#output\_principal\_id) | principal id of the function app system assigned identity |
| <a name="output_tags"></a> [tags](#output\_tags) | tags on the function app |
<!-- END_TF_DOCS -->