# outputs of the jobs prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "storage_account_name" {
  description = "name of the storage account"
  value       = module.storage_account.name
}

output "function_app_name" {
  description = "name of the function app"
  value       = module.function_app.name
}

output "private_endpoint_blob_name" {
  description = "name of the storage private endpoint"
  value       = module.private_endpoint_blob.name
}

output "private_endpoint_sites_name" {
  description = "name of the function app private endpoint"
  value       = module.private_endpoint_sites.name
}

output "private_endpoint_subnet_id" {
  description = "subnet id the private endpoints landed in"
  value       = module.private_endpoint_sites.subnet_id
}
