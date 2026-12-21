# outputs of the app service plan module

output "id" {
  description = "resource id of the app service plan"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the app service plan"
  value       = module.avm.name
}

output "tags" {
  description = "tags on the app service plan"
  value       = merge(var.tags, local.standard_tags)
}
