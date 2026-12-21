# flowtify prod request. storage plus a private endpoint in the platform subnet

locals {
  workload    = "flowtify"
  environment = "prod"
}

module "resource_group" {
  source      = "../../../modules/resource_group"
  workload    = local.workload
  environment = local.environment
  location    = var.location
  owner       = var.owner
  cost_center = var.cost_center
}

module "storage_account" {
  source            = "../../../modules/storage_account"
  workload          = local.workload
  environment       = local.environment
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  owner             = var.owner
  cost_center       = var.cost_center
}

module "private_endpoint" {
  source             = "../../../modules/private_endpoint"
  workload           = local.workload
  environment        = local.environment
  location           = module.resource_group.location
  resource_group_id  = module.resource_group.id
  subnet_id          = var.subnet_id
  target_resource_id = module.storage_account.id
  owner              = var.owner
  cost_center        = var.cost_center
}