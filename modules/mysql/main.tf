# mysql flexible server with public access off, built by the azure verified module. the private endpoint is a separate module

locals {
  name = "mysql-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-dbformysql-flexibleserver/azurerm"
  version = "0.1.9"

  name                         = local.name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  administrator_login          = "mysqladmin"
  administrator_password       = var.administrator_password
  sku_name                     = "B_Standard_B1ms"
  mysql_version                = "8.0.21"
  public_network_access        = "Disabled"
  high_availability            = null
  geo_redundant_backup_enabled = false
  tags                         = merge(var.tags, local.standard_tags)
  enable_telemetry             = false

  storage = {
    size_gb = 32
  }
}