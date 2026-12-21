private endpoint that requires a subnet id.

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
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the private endpoint is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the private endpoint belongs to | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the private endpoint | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the private endpoint. becomes the owner tag | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | resource id of the rg that holds the private endpoint | `string` | n/a | yes |
| <a name="input_role"></a> [role](#input\_role) | optional suffix when a workload needs more than one private endpoint | `string` | `""` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | subnet id the private endpoint lands in | `string` | n/a | yes |
| <a name="input_subresource_names"></a> [subresource\_names](#input\_subresource\_names) | private link subresource names, such as blob | `list(string)` | <pre>[<br/>  "blob"<br/>]</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_target_resource_id"></a> [target\_resource\_id](#input\_target\_resource\_id) | resource id of the service the private endpoint connects to | `string` | n/a | yes |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the private endpoint | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | resource id of the private endpoint |
| <a name="output_name"></a> [name](#output\_name) | name of the private endpoint |
| <a name="output_subnet_id"></a> [subnet\_id](#output\_subnet\_id) | subnet id the private endpoint landed in |
<!-- END_TF_DOCS -->
