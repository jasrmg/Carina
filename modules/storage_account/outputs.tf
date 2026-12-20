# outputs of the storage account module

output "id" {
  description = "resource id of the storage account"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the storage account"
  value       = module.avm.name
}

output "tags" {
  description = "tags on the storage account"
  value       = merge(var.tags, local.standard_tags)
}