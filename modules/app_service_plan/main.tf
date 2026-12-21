# linux app service plan with the standard name and tags, built by the azure verified module

locals {
  name = "asp-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-web-serverfarm/azurerm"
  version = "2.1.0"

  name                   = local.name
  location               = var.location
  parent_id              = var.resource_group_id
  os_type                = "Linux"
  sku_name               = "B1"
  worker_count           = 1
  zone_balancing_enabled = false
  tags                   = merge(var.tags, local.standard_tags)
  enable_telemetry       = false
}
