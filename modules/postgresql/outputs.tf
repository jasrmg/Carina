# outputs of the postgresql module

output "id" {
  description = "resource id of the postgresql server"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the postgresql server"
  value       = module.avm.name
}

output "fqdn" {
  description = "fqdn of the postgresql server"
  value       = module.avm.fqdn
}

output "tags" {
  description = "tags on the postgresql server"
  value       = merge(var.tags, local.standard_tags)
}
