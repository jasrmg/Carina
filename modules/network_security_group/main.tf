# network security group with the standard name and tags, built by the azure verified module

locals {
  name = "nsg-${var.workload}-${var.environment}-${var.role}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-network-networksecuritygroup/azurerm"
  version = "0.7.0"

  name             = local.name
  location         = var.location
  parent_id        = var.resource_group_id
  security_rules   = var.security_rules
  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}