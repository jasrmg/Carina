# rg with the standard name and tags, built by the azure verified module

locals {
  name = "rg-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-resources-resourcegroup/azurerm"
  version = "0.5.0"

  name             = local.name
  location         = var.location
  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}