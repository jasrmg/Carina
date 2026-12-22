# outputs of the log analytics module

output "id" {
  description = "resource id of the log analytics workspace"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the log analytics workspace"
  value       = module.avm.name
}

output "tags" {
  description = "tags on the log analytics workspace"
  value       = merge(var.tags, local.standard_tags)
}