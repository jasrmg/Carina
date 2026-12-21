# virtual network and subnets with the standard name and tags, built by the azure verified module

locals {
  name = "vnet-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }

  subnets = {
    for name, subnet in var.subnets : name => {
      name             = name
      address_prefixes = subnet.address_prefixes
      delegations = subnet.delegation == null ? [] : [{
        name = subnet.delegation.name
        service_delegation = {
          name = subnet.delegation.service_name
        }
      }]
      network_security_group = subnet.network_security_group_id == null ? null : {
        id = subnet.network_security_group_id
      }
      private_endpoint_network_policies = subnet.private_endpoint_network_policies
    }
  }
}

module "avm" {
  source  = "Azure/avm-res-network-virtualnetwork/azurerm"
  version = "0.23.0"

  name             = local.name
  location         = var.location
  parent_id        = var.resource_group_id
  address_space    = var.address_space
  subnets          = local.subnets
  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}