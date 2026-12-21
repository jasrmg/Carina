# postgresql flexible server with public access off, built by the azure verified module. the private endpoint is a separate module

locals {
  name = "psql-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-dbforpostgresql-flexibleserver/azurerm"
  version = "0.3.0"

  name                          = local.name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  administrator_login           = "psqladmin"
  administrator_password        = var.administrator_password
  sku_name                      = "B_Standard_B1ms"
  storage_mb                    = 32768
  public_network_access_enabled = false
  high_availability             = null
  tags                          = merge(var.tags, local.standard_tags)
  enable_telemetry              = false
}
