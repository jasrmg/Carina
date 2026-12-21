# linux function app with public access off, built by the azure verified module. the private endpoint is a separate module

locals {
  name = "func-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-web-site/azurerm"
  version = "0.25.1"

  name                          = local.name
  location                      = var.location
  parent_id                     = var.resource_group_id
  service_plan_resource_id      = var.service_plan_id
  kind                          = "functionapp"
  os_type                       = "Linux"
  https_only                    = true
  public_network_access_enabled = false
  storage_account_name          = var.storage_account_name
  storage_uses_managed_identity = true
  tags                          = merge(var.tags, local.standard_tags)
  enable_telemetry              = false

  managed_identities = {
    system_assigned = true
  }
}