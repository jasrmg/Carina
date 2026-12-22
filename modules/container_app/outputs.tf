# outputs of the container app module

output "id" {
  description = "resource id of the container app"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the container app"
  value       = module.avm.name
}

output "url" {
  description = "https url of the container app"
  value       = module.avm.fqdn_url
}

output "tags" {
  description = "tags on the container app"
  value       = merge(var.tags, local.standard_tags)
}