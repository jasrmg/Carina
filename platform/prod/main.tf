# prod platform. rg and spoke network

locals {
  workload    = "carina"
  environment = "prod"
}

module "resource_group" {
  source      = "../../modules/resource_group"
  workload    = local.workload
  environment = local.environment
  location    = var.location
  owner       = var.owner
  cost_center = var.cost_center
}

module "network" {
  source              = "../../modules/network"
  workload            = local.workload
  environment         = local.environment
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  address_space       = var.address_space
  subnets             = var.subnets
  owner               = var.owner
  cost_center         = var.cost_center
}