# lyra monitoring. prometheus stays internal. grafana is public and needs a password

locals {
  environment = "dev"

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

module "prometheus" {
  source                       = "../../../modules/container_app"
  workload                     = "prometheus"
  environment                  = local.environment
  location                     = var.location
  resource_group_id            = local.resource_group_id
  container_app_environment_id = local.container_app_environment_id
  image                        = var.prometheus_image
  target_port                  = 9090
  external_enabled             = false
  min_replicas                 = 1
  max_replicas                 = 1
  owner                        = var.owner
  cost_center                  = var.cost_center
}

module "grafana" {
  source                       = "../../../modules/container_app"
  workload                     = "grafana"
  environment                  = local.environment
  location                     = var.location
  resource_group_id            = local.resource_group_id
  container_app_environment_id = local.container_app_environment_id
  image                        = var.grafana_image
  target_port                  = 3000
  external_enabled             = true
  system_assigned_identity     = true
  min_replicas                 = 1
  max_replicas                 = 1
  owner                        = var.owner
  cost_center                  = var.cost_center

  environment_variables = {
    PROMETHEUS_URL                    = module.prometheus.url
    GF_SECURITY_ADMIN_USER            = "admin"
    GF_SECURITY_ADMIN_PASSWORD        = var.grafana_admin_password
    GF_USERS_ALLOW_SIGN_UP            = "false"
    GF_AZURE_MANAGED_IDENTITY_ENABLED = "true"
    AZURE_SUBSCRIPTION_ID             = split("/", local.resource_group_id)[2]
  }
}
