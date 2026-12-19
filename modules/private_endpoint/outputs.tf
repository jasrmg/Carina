# outputs of the private endpoint module

output "id" {
  description = "resource id of the private endpoint"
  value       = azurerm_private_endpoint.this.id
}

output "name" {
  description = "name of the private endpoint"
  value       = azurerm_private_endpoint.this.name
}

output "subnet_id" {
  description = "subnet id the private endpoint landed in"
  value       = azurerm_private_endpoint.this.subnet_id
}