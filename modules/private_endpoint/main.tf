# private endpoint that requires a subnet id

locals {
  name = "pe-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

resource "azurerm_private_endpoint" "this" {
  name                = local.name
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id
  tags                = merge(var.tags, local.standard_tags)

  private_service_connection {
    name                           = "psc-${var.workload}-${var.environment}"
    private_connection_resource_id = var.target_resource_id
    subresource_names              = var.subresource_names
    is_manual_connection           = false
  }
}