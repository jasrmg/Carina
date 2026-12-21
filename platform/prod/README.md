prod platform. rg, spoke network, and one nsg per subnet.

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
| <a name="input_address_space"></a> [address\_space](#input\_address\_space) | address prefixes of the vnet | `list(string)` | n/a | yes |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the platform is charged to | `string` | `"portfolio"` | no |
| <a name="input_location"></a> [location](#input\_location) | azure region for the platform | `string` | `"southeastasia"` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the platform | `string` | `"jasrmg"` | no |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | subnet keyed by name. a subnet may carry one service delegation | <pre>map(object({<br/>    address_prefixes = list(string)<br/>    delegation = optional(object({<br/>      name         = string<br/>      service_name = string<br/>      actions      = list(string)<br/>    }))<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | name of the platform rg |
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | subnet ids keyed by subnet name |
| <a name="output_virtual_network_id"></a> [virtual\_network\_id](#output\_virtual\_network\_id) | resource id of the vnet |
<!-- END_TF_DOCS -->
