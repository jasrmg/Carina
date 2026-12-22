# outputs of the container app environment module

output "id" {
  description = "resource id of the container app environment"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the container app environment"
  value       = module.avm.name
}

output "default_domain" {
  description = "default domain of the container app environment"
  value       = module.avm.default_domain
}

output "tags" {
  description = "tags on the container app environment"
  value       = merge(var.tags, local.standard_tags)
}