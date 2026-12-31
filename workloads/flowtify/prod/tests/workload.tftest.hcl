# tests for the flowtify prod workload using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-prod"
    }
  }

  override_resource {
    target = module.log_analytics.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-prod/providers/Microsoft.OperationalInsights/workspaces/log-flowtify-prod"
    }
  }

  override_resource {
    target = module.container_app_environment.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-prod/providers/Microsoft.App/managedEnvironments/cae-flowtify-prod"
      output = {
        properties = {
          defaultDomain = "cae-flowtify-prod.southeastasia.azurecontainerapps.io"
          staticIp      = "203.0.113.10"
        }
      }
    }
  }

  override_ephemeral {
    target = module.container_app_environment.module.avm.ephemeral.azapi_resource_action.shared_keys[0]
    values = {
      output = {
        primarySharedKey = "mock-shared-key"
      }
    }
  }

  override_data {
    target = module.container_app_environment.module.avm.data.azapi_resource.customer_id[0]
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
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod/subnets/container-apps"
}

run "builds_the_environment_on_the_platform_container_apps_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-flowtify-prod"
    error_message = "rg name should be rg-flowtify-prod"
  }

  assert {
    condition     = output.log_analytics_name == "log-flowtify-prod"
    error_message = "log analytics name should be log-flowtify-prod"
  }

  assert {
    condition     = output.container_app_environment_name == "cae-flowtify-prod"
    error_message = "container app environment name should be cae-flowtify-prod"
  }

  assert {
    condition     = output.container_app_subnet_id == var.subnet_id
    error_message = "container app environment should use the platform container-apps subnet id"
  }
}

run "rejects_a_bad_subnet_id" {
  command = plan

  variables {
    subnet_id = "vnet-carina-dev"
  }

  expect_failures = [var.subnet_id]
}
