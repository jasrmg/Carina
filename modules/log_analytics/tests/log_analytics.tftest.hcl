# tests for the log analytics module using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.OperationalInsights/workspaces/log-carina-dev"
    }
  }
}

mock_provider "time" {}

variables {
  workload          = "carina"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_workspace" {
  command = apply

  assert {
    condition     = output.name == "log-carina-dev"
    error_message = "name should be log-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.OperationalInsights/workspaces/log-carina-dev"
    error_message = "id should come from the log analytics workspace"
  }
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}

run "rejects_a_bad_resource_group_id" {
  command = plan

  variables {
    resource_group_id = "rg-carina-dev"
  }

  expect_failures = [var.resource_group_id]
}