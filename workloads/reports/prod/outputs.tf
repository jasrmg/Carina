# outputs of the reports prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "storage_account_name" {
  description = "name of the storage account"
  value       = module.storage_account.name
}