# outputs of the ledger prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "postgresql_name" {
  description = "name of the postgresql server"
  value       = module.postgresql.name
}

output "postgresql_fqdn" {
  description = "fqdn of the postgresql server"
  value       = module.postgresql.fqdn
}

output "private_endpoint_name" {
  description = "name of the private endpoint"
  value       = module.private_endpoint.name
}

output "private_endpoint_subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = module.private_endpoint.subnet_id
}
