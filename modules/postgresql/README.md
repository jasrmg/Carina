postgresql flexible server with public access off. the private endpoint is a separate module.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.12 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.12 |

## Providers

No providers.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_administrator_password"></a> [administrator\_password](#input\_administrator\_password) | administrator password for the postgresql server. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the postgresql server is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the postgresql server belongs to | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the postgresql server | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the postgresql server. becomes the owner tag | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | name of the rg that holds the postgresql server | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the postgresql server | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_fqdn"></a> [fqdn](#output\_fqdn) | fqdn of the postgresql server |
| <a name="output_id"></a> [id](#output\_id) | resource id of the postgresql server |
| <a name="output_name"></a> [name](#output\_name) | name of the postgresql server |
| <a name="output_tags"></a> [tags](#output\_tags) | tags on the postgresql server |
<!-- END_TF_DOCS -->
