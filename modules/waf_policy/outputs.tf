# outputs of the waf policy module

output "id" {
  description = "resource id of the waf policy"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the waf policy"
  value       = module.avm.name
}

output "tags" {
  description = "tags on the waf policy"
  value       = merge(var.tags, local.standard_tags)
}
