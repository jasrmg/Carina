container app pinned by digest. port 3000 and public ingress stay the defaults.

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
| <a name="input_container_app_environment_id"></a> [container\_app\_environment\_id](#input\_container\_app\_environment\_id) | resource id of the container app environment that runs this app | `string` | n/a | yes |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | cost center the container app is charged to. becomes the cost\_center tag | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | environment the container app belongs to | `string` | n/a | yes |
| <a name="input_environment_variables"></a> [environment\_variables](#input\_environment\_variables) | environment variables passed to the container. pass secrets from the environment, never from a committed file | `map(string)` | `{}` | no |
| <a name="input_external_enabled"></a> [external\_enabled](#input\_external\_enabled) | true publishes the app outside the environment. false keeps it reachable only from apps in the same environment | `bool` | `true` | no |
| <a name="input_http_concurrent_requests"></a> [http\_concurrent\_requests](#input\_http\_concurrent\_requests) | concurrent requests per replica before the http scale rule adds a replica | `number` | `10` | no |
| <a name="input_image"></a> [image](#input\_image) | container image pinned by digest, such as ghcr.io/jasrmg/flowtify@sha256:... | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | azure region for the container app | `string` | n/a | yes |
| <a name="input_max_replicas"></a> [max\_replicas](#input\_max\_replicas) | maximum replica count | `number` | `1` | no |
| <a name="input_min_replicas"></a> [min\_replicas](#input\_min\_replicas) | minimum replica count. 0 lets a preview scale to zero | `number` | `1` | no |
| <a name="input_name_suffix"></a> [name\_suffix](#input\_name\_suffix) | optional suffix for a preview app. empty keeps the name app-<workload>-<environment> | `string` | `""` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | person or team that owns the container app. becomes the owner tag | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | resource id of the rg that holds the container app | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | extra tags to add. the standard tags win if a key is repeated | `map(string)` | `{}` | no |
| <a name="input_target_port"></a> [target\_port](#input\_target\_port) | port the container listens on. flowtify and grafana use 3000. prometheus uses 9090 | `number` | `3000` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | short name of the workload that owns the container app | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | resource id of the container app |
| <a name="output_name"></a> [name](#output\_name) | name of the container app |
| <a name="output_tags"></a> [tags](#output\_tags) | tags on the container app |
| <a name="output_url"></a> [url](#output\_url) | https url of the container app |
<!-- END_TF_DOCS -->