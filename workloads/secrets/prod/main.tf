# secrets prod request. key vault plus a private endpoint in the platform subnet

locals {
  workload    = "secrets"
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

module "key_vault" {
  source            = "../../../modules/key_vault"
  workload          = local.workload
  environment       = local.environment
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  tenant_id         = var.tenant_id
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
  target_resource_id = module.key_vault.id
  subresource_names  = ["vault"]
  owner              = var.owner
  cost_center        = var.cost_center
}