# outputs of the portal prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "app_service_plan_name" {
  description = "name of the app service plan"
  value       = module.app_service_plan.name
}

output "app_service_name" {
  description = "name of the app service"
  value       = module.app_service.name
}

output "private_endpoint_name" {
  description = "name of the private endpoint"
  value       = module.private_endpoint.name
}

output "private_endpoint_subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = module.private_endpoint.subnet_id
}
