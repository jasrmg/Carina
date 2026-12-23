# tests for the container app environment module using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.App/managedEnvironments/cae-carina-dev"
      output = {
        properties = {
          defaultDomain = "cae-carina-dev.southeastasia.azurecontainerapps.io"
          staticIp      = "203.0.113.10"
        }
      }
    }
  }

  override_ephemeral {
    target = module.avm.ephemeral.azapi_resource_action.shared_keys[0]
    values = {
      output = {
        primarySharedKey = "mock-shared-key"
      }
    }
  }

  override_data {
    target = module.avm.data.azapi_resource.customer_id[0]
    values = {
      output = {
        properties = {
          customerId = "00000000-0000-0000-0000-000000000000"
        }
      }
    }
  }
}

mock_provider "time" {}

variables {
  workload                   = "carina"
  environment                = "dev"
  location                   = "southeastasia"
  resource_group_id          = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  subnet_id                  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/container-apps"
  log_analytics_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.OperationalInsights/workspaces/log-carina-dev"
  owner                      = "jasrmg"
  cost_center                = "portfolio"
}

run "builds_the_public_environment" {
  command = apply

  assert {
    condition     = output.name == "cae-carina-dev"
    error_message = "name should be cae-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.App/managedEnvironments/cae-carina-dev"
    error_message = "id should come from the container app environment"
  }

  assert {
    condition     = output.default_domain == "cae-carina-dev.southeastasia.azurecontainerapps.io"
    error_message = "default domain should come from the container app environment"
  }

  assert {
    condition     = output.workload_profile_type == "Consumption"
    error_message = "environment should use the Consumption workload profile"
  }
}

run "rejects_an_empty_subnet_id" {
  command = plan

  variables {
    subnet_id = ""
  }

  expect_failures = [var.subnet_id]
}

run "rejects_a_bad_workspace_id" {
  command = plan

  variables {
    log_analytics_workspace_id = "log-carina-dev"
  }

  expect_failures = [var.log_analytics_workspace_id]
}