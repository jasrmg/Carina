# outputs of the storage account module

output "id" {
  description = "resource id of the storage account"
  value       = azurerm_storage_account.this.id
}

output "name" {
  description = "name of the storage account"
  value       = azurerm_storage_account.this.name
}