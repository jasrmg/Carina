# outputs of the secrets prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "key_vault_name" {
  description = "name of the key vault"
  value       = module.key_vault.name
}

output "key_vault_uri" {
  description = "uri of the key vault"
  value       = module.key_vault.uri
}

output "private_endpoint_name" {
  description = "name of the private endpoint"
  value       = module.private_endpoint.name
}

output "private_endpoint_subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = module.private_endpoint.subnet_id
}