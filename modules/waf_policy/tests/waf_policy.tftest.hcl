# tests for the waf policy module using mock azure providers

mock_provider "azurerm" {
  override_resource {
    target = module.avm.azurerm_web_application_firewall_policy.this
    values = {
      id                  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/waf-carina-dev"
      http_listener_ids   = []
      path_based_rule_ids = []
    }
  }
}

mock_provider "azapi" {}

variables {
  workload          = "carina"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_prevention_policy" {
  command = apply

  assert {
    condition     = output.name == "waf-carina-dev"
    error_message = "name should be waf-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/waf-carina-dev"
    error_message = "id should come from the waf policy"
  }
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}
