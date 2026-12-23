# flowtify prod request. container app on the platform container-apps subnet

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

module "container_app" {
  source                       = "../../../modules/container_app"
  workload                     = local.workload
  environment                  = local.environment
  location                     = module.resource_group.location
  resource_group_id            = module.resource_group.id
  container_app_environment_id = module.container_app_environment.id
  image                        = var.image
  owner                        = var.owner
  cost_center                  = var.cost_center

  environment_variables = {
    ENVIRONMENT                  = local.environment
    FIREBASE_API_KEY             = var.firebase_api_key
    FIREBASE_AUTH_DOMAIN         = var.firebase_auth_domain
    FIREBASE_PROJECT_ID          = var.firebase_project_id
    FIREBASE_STORAGE_BUCKET      = var.firebase_storage_bucket
    FIREBASE_MESSAGING_SENDER_ID = var.firebase_messaging_sender_id
    FIREBASE_APP_ID              = var.firebase_app_id
    CLOUDINARY_UPLOAD_PRESET     = var.cloudinary_upload_preset
    CLOUDINARY_CLOUD_NAME        = var.cloudinary_cloud_name
    OPENWEATHER_API_KEY          = var.openweather_api_key
  }
}