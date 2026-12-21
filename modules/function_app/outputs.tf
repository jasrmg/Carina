# outputs of the function app module

output "id" {
  description = "resource id of the function app"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the function app"
  value       = module.avm.name
}

output "principal_id" {
  description = "principal id of the function app system assigned identity"
  value       = module.avm.system_assigned_mi_principal_id
}

output "tags" {
  description = "tags on the function app"
  value       = merge(var.tags, local.standard_tags)
}