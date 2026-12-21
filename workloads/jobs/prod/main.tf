# jobs prod request. function app, storage, and private endpoints in the platform subnet

locals {
  workload    = "jobs"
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

  role_assignments = {
    function_blob = {
      role_definition_id_or_name = "Storage Blob Data Owner"
      principal_id               = module.function_app.principal_id
    }
  }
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

module "function_app" {
  source               = "../../../modules/function_app"
  workload             = local.workload
  environment          = local.environment
  location             = module.resource_group.location
  resource_group_id    = module.resource_group.id
  service_plan_id      = module.app_service_plan.id
  storage_account_name = module.storage_account.name
  owner                = var.owner
  cost_center          = var.cost_center
}

module "private_endpoint_blob" {
  source             = "../../../modules/private_endpoint"
  workload           = local.workload
  environment        = local.environment
  role               = "blob"
  location           = module.resource_group.location
  resource_group_id  = module.resource_group.id
  subnet_id          = var.subnet_id
  target_resource_id = module.storage_account.id
  subresource_names  = ["blob"]
  owner              = var.owner
  cost_center        = var.cost_center
}

module "private_endpoint_sites" {
  source             = "../../../modules/private_endpoint"
  workload           = local.workload
  environment        = local.environment
  role               = "sites"
  location           = module.resource_group.location
  resource_group_id  = module.resource_group.id
  subnet_id          = var.subnet_id
  target_resource_id = module.function_app.id
  subresource_names  = ["sites"]
  owner              = var.owner
  cost_center        = var.cost_center
}
