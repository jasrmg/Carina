# key vault with public access off, built by the azure verified module. the private endpoint is a separate module

locals {
  name = "kv-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-keyvault-vault/azurerm"
  version = "0.13.2"

  name                          = local.name
  location                      = var.location
  parent_id                     = var.resource_group_id
  tenant_id                     = var.tenant_id
  sku_name                      = "standard"
  public_network_access_enabled = false
  purge_protection_enabled      = true
  tags                          = merge(var.tags, local.standard_tags)
  enable_telemetry              = false
}