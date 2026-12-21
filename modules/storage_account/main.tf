# storage account with the standard name and tags, built by the azure verified module. no subnet id

locals {
  name = "st${var.workload}${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-storage-storageaccount/azurerm"
  version = "0.11.2"

  name                            = local.name
  location                        = var.location
  parent_id                       = var.resource_group_id
  account_sku_name                = "Standard_LRS"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  public_network_access_enabled   = false
  shared_access_key_enabled       = false
  tags                            = merge(var.tags, local.standard_tags)
  enable_telemetry                = false
  role_assignments                = var.role_assignments

  network_rules = {
    default_action = "Deny"
    bypass         = ["AzureServices"]
  }
}