# portal prod request. app service plus a private endpoint in the platform subnet

locals {
  workload    = "portal"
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

module "app_service_plan" {
  source            = "../../../modules/app_service_plan"
  workload          = local.workload
  environment       = local.environment
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  owner             = var.owner
  cost_center       = var.cost_center
}

module "app_service" {
  source            = "../../../modules/app_service"
  workload          = local.workload
  environment       = local.environment
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  service_plan_id   = module.app_service_plan.id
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
  target_resource_id = module.app_service.id
  subresource_names  = ["sites"]
  owner              = var.owner
  cost_center        = var.cost_center
}
