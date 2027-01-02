# container app built by the azure verified module. port 3000 and public ingress stay the defaults

locals {
  name = var.name_suffix == "" ? "app-${var.workload}-${var.environment}" : "app-${var.workload}-${var.environment}-${var.name_suffix}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-app-containerapp/azurerm"
  version = "0.10.0"

  name                                  = local.name
  location                              = var.location
  resource_group_name                   = regex("[^/]+$", var.resource_group_id)
  container_app_environment_resource_id = var.container_app_environment_id

  template = {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas
    http_scale_rules = [{
      name                = "http"
      concurrent_requests = tostring(var.http_concurrent_requests)
    }]
    containers = [
      {
        name   = var.workload
        image  = var.image
        cpu    = 0.5
        memory = "1Gi"
        env = [
          for name, value in var.environment_variables : {
            name  = name
            value = value
          }
        ]
      }
    ]
  }

  ingress = {
    external_enabled = var.external_enabled
    target_port      = var.target_port
    transport        = "auto"
    traffic_weight = [
      {
        latest_revision = true
        percentage      = 100
      }
    ]
  }

  managed_identities = {
    system_assigned = var.system_assigned_identity
  }
  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}