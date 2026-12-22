# azure firewall, basic sku, built by the azure verified module. left uncalled so apply does not create it

locals {
  name = "afw-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-network-azurefirewall/azurerm"
  version = "0.5.0"

  name                = local.name
  location            = var.location
  parent_id           = var.resource_group_id
  resource_group_name = regex("[^/]+$", var.resource_group_id)
  firewall_sku_name   = "AZFW_VNet"
  firewall_sku_tier   = "Basic"
  firewall_zones      = []
  ip_configurations = {
    default = {
      name                 = "default"
      subnet_id            = var.subnet_id
      public_ip_address_id = var.public_ip_address_id
    }
  }
  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}
