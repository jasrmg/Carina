reports prod request. storage with no subnet id.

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

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | name of the workload rg |
| <a name="output_storage_account_name"></a> [storage\_account\_name](#output\_storage\_account\_name) | name of the storage account |
<!-- END_TF_DOCS -->
