flowtify prod request. container app on the platform container-apps subnet.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.12 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.12 |
| <a name="requirement_time"></a> [time](#requirement\_time) | ~> 0.13 |

## Providers

No providers.

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_cloudinary_cloud_name"></a> [cloudinary\_cloud\_name](#input\_cloudinary\_cloud\_name) | cloudinary cloud name for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_cloudinary_upload_preset"></a> [cloudinary\_upload\_preset](#input\_cloudinary\_upload\_preset) | cloudinary unsigned upload preset for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the workload is charged to | `string` | `"portfolio"` | no |
| <a name="input_firebase_api_key"></a> [firebase\_api\_key](#input\_firebase\_api\_key) | firebase api key for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_firebase_app_id"></a> [firebase\_app\_id](#input\_firebase\_app\_id) | firebase app id for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_firebase_auth_domain"></a> [firebase\_auth\_domain](#input\_firebase\_auth\_domain) | firebase auth domain for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_firebase_messaging_sender_id"></a> [firebase\_messaging\_sender\_id](#input\_firebase\_messaging\_sender\_id) | firebase messaging sender id for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_firebase_project_id"></a> [firebase\_project\_id](#input\_firebase\_project\_id) | firebase project id for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_firebase_storage_bucket"></a> [firebase\_storage\_bucket](#input\_firebase\_storage\_bucket) | firebase storage bucket for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_image"></a> [image](#input\_image) | flowtify image pinned by digest. pass a main build, never a pull request tag | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the workload | `string` | `"southeastasia"` | no |
| <a name="input_openweather_api_key"></a> [openweather\_api\_key](#input\_openweather\_api\_key) | openweather api key for the azure copy. pass it from the environment, never from a committed file | `string` | n/a | yes |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the workload | `string` | `"jasrmg"` | no |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | container-apps subnet id from the platform outputs | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_container_app_environment_name"></a> [container\_app\_environment\_name](#output\_container\_app\_environment\_name) | name of the container app environment |
| <a name="output_container_app_name"></a> [container\_app\_name](#output\_container\_app\_name) | name of the container app |
| <a name="output_container_app_subnet_id"></a> [container\_app\_subnet\_id](#output\_container\_app\_subnet\_id) | subnet id the container app environment landed in |
| <a name="output_container_app_url"></a> [container\_app\_url](#output\_container\_app\_url) | https url of the container app |
| <a name="output_log_analytics_name"></a> [log\_analytics\_name](#output\_log\_analytics\_name) | name of the log analytics workspace |
| <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name) | name of the workload rg |
<!-- END_TF_DOCS -->
