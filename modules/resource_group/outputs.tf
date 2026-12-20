# outputs of the rg module

output "id" {
  description = "resource id of the rg"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the rg"
  value       = module.avm.name
}

output "location" {
  description = "azure region of the rg"
  value       = module.avm.location
}

output "tags" {
  description = "tags on the rg"
  value       = module.avm.resource.tags
}
