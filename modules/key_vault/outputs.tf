# outputs of the key vault module

output "id" {
  description = "resource id of the key vault"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the key vault"
  value       = module.avm.name
}

output "uri" {
  description = "uri of the key vault"
  value       = module.avm.uri
}

output "tags" {
  description = "tags on the key vault"
  value       = merge(var.tags, local.standard_tags)
}