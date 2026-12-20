# outputs of the network module

output "id" {
  description = "resource id of the vnet"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the vnet"
  value       = module.avm.name
}

output "subnet_ids" {
  description = "subnet ids keyed by subnet name"
  value       = { for name, subnet in module.avm.subnets : name => subnet.resource_id }
}

output "tags" {
  description = "tags of the vnet"
  value       = module.avm.resource.tags
}