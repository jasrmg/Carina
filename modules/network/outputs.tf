# outputs of the network module

output "id" {
    description = "resource id of the vnet"
    value       = azurerm_virtual_network.this.id
}

output "name" {
    description = "name of the vnet"
    value       = azurerm_virtual_network.this.name
}

output "subnet_ids" {
    description = "subnet ids keyed by subnet name"
    value       = { for name, subnet in azurerm_subnet.this : name => subnet.id }
}