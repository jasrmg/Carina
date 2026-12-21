# outputs of the app service module

output "id" {
  description = "resource id of the app service"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the app service"
  value       = module.avm.name
}

output "tags" {
  description = "tags on the app service"
  value       = merge(var.tags, local.standard_tags)
}
