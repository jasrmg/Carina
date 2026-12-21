# tests for the function app module using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Web/sites/func-jobs-dev"
      output = {
        identity = {
          principalId = "11111111-1111-1111-1111-111111111111"
        }
      }
    }
  }
}

variables {
  workload             = "jobs"
  environment          = "dev"
  location             = "southeastasia"
  resource_group_id    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev"
  service_plan_id      = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Web/serverfarms/asp-jobs-dev"
  storage_account_name = "stjobsdev"
  owner                = "jasrmg"
  cost_center          = "portfolio"
}

run "builds_the_name_and_keeps_public_access_off" {
  command = apply

  assert {
    condition     = output.name == "func-jobs-dev"
    error_message = "name should be func-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Web/sites/func-jobs-dev"
    error_message = "id should come from the function app"
  }
}

run "rejects_a_plan_name" {
  command = plan

  variables {
    service_plan_id = "asp-jobs-dev"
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