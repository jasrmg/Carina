# virtual network and subnets with the standard name and tags

locals {
    name = "vnet-${var.workload}-${var.environment}"

    standard_tags = {
        owner       = var.owner
        environment = var.environment
        cost_center = var.cost_center
        managed_by  = "terraform"
    }
}

resource "azurerm_virtual_network" "this" {
    name                = local.name
    location            = var.location
    resource_group_name = var.resource_group_name
    address_space       = var.address_space
    tags                = merge(var.tags, local.standard_tags)
}

resource "azurerm_subnets" "this" {
    for_each = var.subnets

    name                    = each.key
    resource_group_name     = var.resource_group_name
    virtual_network_name    = azurerm_virtual_network.this.name
    address_prefixes        = each.value.address_prefixes

    dynamic "delegation" {
        for_each = each.value.delegation == null ? [] : [each.value.delegation]
        content {
            name = delegation.value.name
            service_delegation {
                name    = delegation.value.service_name
                actions = delegation.value.actions
            }
        }
    }
}