azure firewall, basic sku, with no availability zones. left uncalled so apply does not create it.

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
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the firewall is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the firewall belongs to | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the firewall | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the firewall. becomes the owner tag | `string` | n/a | yes |
| <a name="input_public_ip_address_id"></a> [public\_ip\_address\_id](#input\_public\_ip\_address\_id) | resource id of the public ip the firewall uses | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | resource id of the rg that holds the firewall | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | id of the subnet named AzureFirewallSubnet | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the firewall | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | resource id of the firewall |
| <a name="output_name"></a> [name](#output\_name) | name of the firewall |
| <a name="output_private_ip_address"></a> [private\_ip\_address](#output\_private\_ip\_address) | private ip address of the firewall |
| <a name="output_tags"></a> [tags](#output\_tags) | tags on the firewall |
<!-- END_TF_DOCS -->