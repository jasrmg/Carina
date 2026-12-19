# outputs of the prod platform. workloads read the network ids from here

output "resource_group_name" {
  description = "name of the platform rg"
  value       = module.resource_group.name
}

output "virtual_network_id" {
  description = "resource id of the vnet"
  value       = module.network.id
}

output "subnet_ids" {
  description = "subnet ids keyed by subnet name"
  value       = module.network.subnet_ids
}
