# flowtify prod request. container apps environment on the platform container-apps subnet

locals {
  workload    = "flowtify"
  environment = "prod"

  container_apps_subnet_id = var.subnet_id != "" ? var.subnet_id : data.terraform_remote_state.platform[0].outputs.subnet_ids["container-apps"]
}

data "terraform_remote_state" "platform" {
  count   = var.subnet_id == "" ? 1 : 0
  backend = "azurerm"

  config = {
    resource_group_name  = var.state_resource_group
    storage_account_name = var.state_storage_account
    container_name       = var.state_container
    key                  = "platform/${local.environment}.tfstate"
    use_azuread_auth     = true
    use_oidc             = true
  }
}

module "resource_group" {
  source      = "../../../modules/resource_group"
  workload    = local.workload
  environment = local.environment
  location    = var.location
  owner       = var.owner
  cost_center = var.cost_center
}

module "log_analytics" {
  source            = "../../../modules/log_analytics"
  workload          = local.workload
  environment       = local.environment
  location          = module.resource_group.location
  resource_group_id = module.resource_group.id
  owner             = var.owner
  cost_center       = var.cost_center
}

module "container_app_environment" {
  source                     = "../../../modules/container_app_environment"
  workload                   = local.workload
  environment                = local.environment
  location                   = module.resource_group.location
  resource_group_id          = module.resource_group.id
  subnet_id                  = local.container_apps_subnet_id
  log_analytics_workspace_id = module.log_analytics.id
  owner                      = var.owner
  cost_center                = var.cost_center
}
