# flowtify pull request preview. one container app inside the existing dev environment

locals {
  workload    = "flowtify"
  environment = "dev"
  name_suffix = "pr${var.pull_request_number}"

  use_remote_state = var.resource_group_id == "" && var.container_app_environment_id == ""

  resource_group_id            = local.use_remote_state ? data.terraform_remote_state.flowtify[0].outputs.resource_group_id : var.resource_group_id
  container_app_environment_id = local.use_remote_state ? data.terraform_remote_state.flowtify[0].outputs.container_app_environment_id : var.container_app_environment_id
}

data "terraform_remote_state" "flowtify" {
  count   = local.use_remote_state ? 1 : 0
  backend = "azurerm"

  config = {
    resource_group_name  = var.state_resource_group
    storage_account_name = var.state_storage_account
    container_name       = var.state_container
    key                  = "workloads/flowtify/dev.tfstate"
    use_azuread_auth     = true
    use_oidc             = true
  }
}

module "container_app" {
  source                       = "../../modules/container_app"
  workload                     = local.workload
  environment                  = local.environment
  location                     = var.location
  resource_group_id            = local.resource_group_id
  container_app_environment_id = local.container_app_environment_id
  image                        = var.image
  name_suffix                  = local.name_suffix
  min_replicas                 = 0
  max_replicas                 = 1
  owner                        = var.owner
  cost_center                  = var.cost_center

  environment_variables = {
    ENVIRONMENT                  = "preview"
    PREVIEW_PR                   = tostring(var.pull_request_number)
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