# outputs of the catalog prod workload

output "resource_group_name" {
  description = "name of the workload rg"
  value       = module.resource_group.name
}

output "mysql_name" {
  description = "name of the mysql server"
  value       = module.mysql.name
}

output "mysql_fqdn" {
  description = "fqdn of the mysql server"
  value       = module.mysql.fqdn
}

output "private_endpoint_name" {
  description = "name of the private endpoint"
  value       = module.private_endpoint.name
}

output "private_endpoint_subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = module.private_endpoint.subnet_id
}
