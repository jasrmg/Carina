# outputs of the flowtify prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "log_analytics_name" {
  description = "name of the log analytics workspace"
  value       = module.log_analytics.name
}

output "container_app_environment_name" {
  description = "name of the container app environment"
  value       = module.container_app_environment.name
}

output "container_app_name" {
  description = "name of the container app"
  value       = module.container_app.name
}

output "container_app_url" {
  description = "https url of the container app"
  value       = module.container_app.url
}

output "container_app_subnet_id" {
  description = "subnet id the container app environment landed in"
  value       = local.container_apps_subnet_id
}

output "resource_group_id" {
  description = "resource id of the workload rg"
  value       = module.resource_group.id
}

output "container_app_environment_id" {
  description = "resource id of the container app environment"
  value       = module.container_app_environment.id
}