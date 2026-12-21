# outputs of the network security group module

output "id" {
  description = "resource id of the network security group"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the network security group"
  value       = module.avm.name
}

output "tags" {
  description = "tags on the network security group"
  value       = merge(var.tags, local.standard_tags)
}