# outputs of the flowtify prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "storage_account_name" {
  description = "name of the storage account"
  value       = module.storage_account.name
}

output "private_endpoint_name" {
  description = "name of the private endpoint"
  value       = module.private_endpoint.name
}

output "private_endpoint_subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = module.private_endpoint.subnet_id
}