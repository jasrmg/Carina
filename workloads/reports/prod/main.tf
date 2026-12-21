# reports prod request. storage with no subnet id

locals {
  workload    = "reports"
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