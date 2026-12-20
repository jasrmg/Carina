# outputs of the private endpoint module

output "id" {
  description = "resource id of the private endpoint"
  value       = module.avm.resource_id
}

output "name" {
  description = "name of the private endpoint"
  value       = module.avm.name
}

output "subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = var.subnet_id
}