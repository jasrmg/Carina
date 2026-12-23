# public container apps environment on the platform subnet, built by the azure verified module

locals {
  name = "cae-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-app-managedenvironment/azurerm"
  version = "0.6.0"

  name                = local.name
  location            = var.location
  resource_group_name = regex("[^/]+$", var.resource_group_id)

  log_analytics_workspace = {
    resource_id = var.log_analytics_workspace_id
  }

  vnet_configuration = {
    infrastructure_subnet_id = var.subnet_id
    internal                 = false
  }

  workload_profiles = [{
    name                  = "Consumption"
    workload_profile_type = "Consumption"
  }]

  public_network_access = "Enabled"
  tags                  = merge(var.tags, local.standard_tags)
  enable_telemetry      = false
}