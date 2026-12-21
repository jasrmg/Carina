# private endpoint that requires a subnet id, built by the azure verified module

locals {
  name = var.role == "" ? "pe-${var.workload}-${var.environment}" : "pe-${var.workload}-${var.environment}-${var.role}"
  psc  = var.role == "" ? "psc-${var.workload}-${var.environment}" : "psc-${var.workload}-${var.environment}-${var.role}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-network-privateendpoint/azurerm"
  version = "0.3.1"

  name                            = local.name
  location                        = var.location
  parent_id                       = var.resource_group_id
  subnet_resource_id              = var.subnet_id
  private_connection_resource_id  = var.target_resource_id
  subresource_names               = var.subresource_names
  private_service_connection_name = local.psc
  network_interface_name          = "nic-${local.name}"
  tags                            = merge(var.tags, local.standard_tags)
  enable_telemetry                = false
}