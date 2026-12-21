# prod platform. rg, spoke network, and one nsg per subnet

locals {
  workload    = "carina"
  environment = "prod"

  container_apps_rules = {
    allow_azure_load_balancer = {
      name                       = "AllowAzureLoadBalancerInbound"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["30000-32767"]
      source_address_prefix      = "AzureLoadBalancer"
      destination_address_prefix = "*"
      description                = "allow azure load balancer probes"
    }
    allow_https_from_vnet = {
      name                       = "AllowHttpsFromVnet"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["443", "31443"]
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "*"
      description                = "allow https from inside the vnet"
    }
    allow_http_from_vnet = {
      name                       = "AllowHttpFromVnet"
      priority                   = 120
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["80", "31080"]
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "*"
      description                = "allow http from inside the vnet"
    }
    deny_internet_inbound = {
      name                       = "DenyInternetInbound"
      priority                   = 4096
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "Internet"
      destination_address_prefix = "*"
      description                = "deny inbound internet traffic"
    }
  }

  private_endpoint_rules = {
    allow_https_from_vnet = {
      name                       = "AllowHttpsFromVnet"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "*"
      description                = "allow https to private endpoints from inside the vnet"
    }
    allow_postgres_from_vnet = {
      name                       = "AllowPostgresFromVnet"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "5432"
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "*"
      description                = "allow postgresql to private endpoints from inside the vnet"
    }
    allow_mysql_from_vnet = {
      name                       = "AllowMysqlFromVnet"
      priority                   = 120
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "3306"
      source_address_prefix      = "VirtualNetwork"
      destination_address_prefix = "*"
      description                = "allow mysql to private endpoints from inside the vnet"
    }
    deny_internet_inbound = {
      name                       = "DenyInternetInbound"
      priority                   = 4096
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "Internet"
      destination_address_prefix = "*"
      description                = "deny inbound internet traffic"
    }
  }

  subnets = {
    for name, subnet in var.subnets : name => merge(subnet, {
      network_security_group_id         = name == "container-apps" ? module.network_security_group_container_apps.id : module.network_security_group_private_endpoints.id
      private_endpoint_network_policies = name == "private-endpoints" ? "Enabled" : "Disabled"
    })
  }
}

module "resource_group" {
  source      = "../../modules/resource_group"
  workload    = local.workload
  environment = local.environment
  location    = var.location
  owner       = var.owner
  cost_center = var.cost_center
}

module "network_security_group_container_apps" {
  source            = "../../modules/network_security_group"
  workload          = local.workload
  environment       = local.environment
  role              = "container-apps"
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  security_rules    = local.container_apps_rules
  owner             = var.owner
  cost_center       = var.cost_center
}

module "network_security_group_private_endpoints" {
  source            = "../../modules/network_security_group"
  workload          = local.workload
  environment       = local.environment
  role              = "private-endpoints"
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  security_rules    = local.private_endpoint_rules
  owner             = var.owner
  cost_center       = var.cost_center
}

module "network" {
  source            = "../../modules/network"
  workload          = local.workload
  environment       = local.environment
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  address_space     = var.address_space
  subnets           = local.subnets
  owner             = var.owner
  cost_center       = var.cost_center
}
