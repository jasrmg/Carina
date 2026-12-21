# tests for the app service plan module using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/serverfarms/asp-portal-dev"
    }
  }
}

variables {
  workload          = "portal"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_name_and_standard_tags" {
  command = apply

  assert {
    condition     = output.name == "asp-portal-dev"
    error_message = "name should be asp-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/serverfarms/asp-portal-dev"
    error_message = "id should come from the app service plan"
  }

  assert {
    condition = tomap(output.tags) == tomap({
      owner       = "jasrmg"
      environment = "dev"
      cost_center = "portfolio"
      managed_by  = "terraform"
    })
    error_message = "standard tags are wrong"
  }
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}

run "rejects_a_resource_group_name" {
  command = plan

  variables {
    resource_group_id = "rg-portal-dev"
  }

  expect_failures = [var.resource_group_id]
}
