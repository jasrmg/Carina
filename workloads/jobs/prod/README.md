jobs prod request. function app, storage, and private endpoints in the platform subnet.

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
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the workload is charged to | `string` | `"portfolio"` | no |
| <a name="input_location"></a> [location](#input\_location) | azure region for the workload | `string` | `"southeastasia"` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the workload | `string` | `"jasrmg"` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | private-endpoints subnet id from the platform outputs | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_function_app_name"></a> [function\_app\_name](#output\_function\_app\_name) | name of the function app |
| <a name="output_private_endpoint_blob_name"></a> [private\_endpoint\_blob\_name](#output\_private\_endpoint\_blob\_name) | name of the storage private endpoint |
| <a name="output_private_endpoint_sites_name"></a> [private\_endpoint\_sites\_name](#output\_private\_endpoint\_sites\_name) | name of the function app private endpoint |
| <a name="output_private_endpoint_subnet_id"></a> [private\_endpoint\_subnet\_id](#output\_private\_endpoint\_subnet\_id) | subnet id the private endpoints landed in |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | name of the workload rg |
| <a name="output_storage_account_name"></a> [storage\_account\_name](#output\_storage\_account\_name) | name of the storage account |
<!-- END_TF_DOCS -->