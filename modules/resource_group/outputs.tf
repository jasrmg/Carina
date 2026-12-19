# outputs of the rg module

output "id" {
  description = "resource id of the rg"
  value       = azurerm_resource_group.this.id
}

output "name" {
  description = "name of the rg"
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "azure region of the rg"
  value       = azurerm_resource_group.this.location
}
