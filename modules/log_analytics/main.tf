# log analytics workspace for container app logs, built by the azure verified module

locals {
  name = "log-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-operationalinsights-workspace/azurerm"
  version = "0.8.0"

  name                                                  = local.name
  location                                              = var.location
  parent_id                                             = var.resource_group_id
  log_analytics_workspace_sku                           = "PerGB2018"
  log_analytics_workspace_retention_in_days             = 30
  log_analytics_workspace_shared_keys_retrieval_enabled = false
  log_analytics_workspace_internet_ingestion_enabled    = "true"
  log_analytics_workspace_internet_query_enabled        = "true"
  tags                                                  = merge(var.tags, local.standard_tags)
  enable_telemetry                                      = false
}