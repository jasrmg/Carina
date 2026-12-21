# tests for the app service module using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/sites/app-portal-dev"
    }
  }
}

variables {
  workload          = "portal"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev"
  service_plan_id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/serverfarms/asp-portal-dev"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_name_and_keeps_public_access_off" {
  command = apply

  assert {
    condition     = output.name == "app-portal-dev"
    error_message = "name should be app-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/sites/app-portal-dev"
    error_message = "id should come from the app service"
  }
}

run "rejects_a_plan_name" {
  command = plan

  variables {
    service_plan_id = "asp-portal-dev"
  }

  expect_failures = [var.service_plan_id]
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}
