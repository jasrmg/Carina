# outputs of the firewall module

output "id" {
  description = "resource id of the firewall"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the firewall"
  value       = module.avm.name
}

output "private_ip_address" {
  description = "private ip address of the firewall"
  value       = module.avm.private_ip_address
}

output "tags" {
  description = "tags on the firewall"
  value       = merge(var.tags, local.standard_tags)
}
