virtual network and subnets with the standard name and tags.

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
| <a name="input_address_space"></a> [address\_space](#input\_address\_space) | address prefixes of the virtual network | `list(string)` | n/a | yes |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the network is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the network belongs to | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the network | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the network. becomes the owner tag | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | resource id of the rg that holds the network | `string` | n/a | yes |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | subnets keyed by name. a subnet may carry one service delegation and one network security group | <pre>map(object({<br/>    address_prefixes = list(string)<br/>    delegation = optional(object({<br/>      name         = string<br/>      service_name = string<br/>      actions      = list(string)<br/>    }))<br/>    network_security_group_id         = optional(string)<br/>    private_endpoint_network_policies = optional(string, "Enabled")<br/>  }))</pre> | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the network | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | resource id of the vnet |
| <a name="output_name"></a> [name](#output\_name) | name of the vnet |
| <a name="output_subnet_ids"></a> [subnet\_ids](#output\_subnet\_ids) | subnet ids keyed by subnet name |
| <a name="output_tags"></a> [tags](#output\_tags) | tags of the vnet |
<!-- END_TF_DOCS -->
