network security group with the standard name and tags. one group protects one subnet role.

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
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the network security group is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the network security group belongs to | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the network security group | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the network security group. becomes the owner tag | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | resource id of the rg that holds the network security group | `string` | n/a | yes |
| <a name="input_role"></a> [role](#input\_role) | subnet role this network security group protects | `string` | n/a | yes |
| <a name="input_security_rules"></a> [security\_rules](#input\_security\_rules) | security rules keyed by a stable name | <pre>map(object({<br/>    name                       = string<br/>    priority                   = number<br/>    direction                  = string<br/>    access                     = string<br/>    protocol                   = string<br/>    source_port_range          = optional(string)<br/>    destination_port_range     = optional(string)<br/>    destination_port_ranges    = optional(set(string))<br/>    source_address_prefix      = optional(string)<br/>    destination_address_prefix = optional(string)<br/>    description                = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the network security group | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | resource id of the network security group |
| <a name="output_name"></a> [name](#output\_name) | name of the network security group |
| <a name="output_tags"></a> [tags](#output\_tags) | tags on the network security group |
<!-- END_TF_DOCS -->
