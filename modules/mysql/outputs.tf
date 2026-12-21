# outputs of the mysql module

output "id" {
  description = "resource id of the mysql server"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the mysql server"
  value       = module.avm.resource_name
}

output "fqdn" {
  description = "fqdn of the mysql server"
  value       = module.avm.resource_fqdn
}

output "tags" {
  description = "tags on the mysql server"
  value       = merge(var.tags, local.standard_tags)
}