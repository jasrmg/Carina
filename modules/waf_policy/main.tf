 # application gateway waf policy, prevention mode, built by the azure verified module. left uncalled so apply does not create it

locals {
  name = "waf-${var.workload}-${var.environment}"

  standard_tags = {
    owner       = var.owner
    environment = var.environment
    cost_center = var.cost_center
    managed_by  = "terraform"
  }
}

module "avm" {
  source  = "Azure/avm-res-network-applicationgatewaywebapplicationfirewallpolicy/azurerm"
  version = "0.3.0"

  name                = local.name
  location            = var.location
  resource_group_name = regex("[^/]+$", var.resource_group_id)
  policy_settings = {
    enabled = true
    mode    = "Prevention"
  }
  managed_rules = {
    managed_rule_set = {
      owasp = {
        type    = "OWASP"
        version = "3.2"
      }
    }
  }
  tags             = merge(var.tags, local.standard_tags)
  enable_telemetry = false
}