# api management on the consumption sku, built by the azure verified module. left uncalled so apply does not create it

locals {
  name = "apim-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-apimanagement-service/azurerm"
  version = "0.10.0"

  name                = local.name
  location            = var.location
  resource_group_name = regex("[^/]+$", var.resource_group_id)
  publisher_name      = var.publisher_name
  publisher_email     = var.publisher_email
  sku_name            = "Consumption_0"
  tags                = merge(var.tags, local.standard_tags)
  enable_telemetry    = false
}
