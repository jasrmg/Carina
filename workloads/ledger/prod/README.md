ledger prod request. postgresql plus a private endpoint in the platform subnet.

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
| <a name="input_administrator_password"></a> [administrator\_password](#input\_administrator\_password) | administrator password for postgresql. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the workload is charged to | `string` | `"portfolio"` | no |
| <a name="input_location"></a> [location](#input\_location) | azure region for the workload | `string` | `"southeastasia"` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the workload | `string` | `"jasrmg"` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | private-endpoints subnet id from the platform outputs | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_postgresql_fqdn"></a> [postgresql\_fqdn](#output\_postgresql\_fqdn) | fqdn of the postgresql server |
| <a name="output_postgresql_name"></a> [postgresql\_name](#output\_postgresql\_name) | name of the postgresql server |
| <a name="output_private_endpoint_name"></a> [private\_endpoint\_name](#output\_private\_endpoint\_name) | name of the private endpoint |
| <a name="output_private_endpoint_subnet_id"></a> [private\_endpoint\_subnet\_id](#output\_private\_endpoint\_subnet\_id) | subnet id the private endpoint landed in |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | name of the workload rg |
<!-- END_TF_DOCS -->
