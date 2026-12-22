# public container app on port 3000, built by the azure verified module

locals {
  name = "app-${var.workload}-${var.environment}"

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
    min_replicas = 1
    max_replicas = 1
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
    external_enabled = true
    target_port      = 3000
    transport        = "auto"
    traffic_weight = [
      {
        latest_revision = true
        percentage      = 100
      }
    ]
  }

  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}