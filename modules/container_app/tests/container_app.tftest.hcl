# tests for the container app module using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.container_app
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.App/containerApps/app-carina-dev"
      output = {
        properties = {
          customDomainVerificationId = "mock-verification"
          latestReadyRevisionName    = "app-carina-dev--mock"
          latestRevisionName         = "app-carina-dev--mock"
          outboundIpAddresses        = ["203.0.113.10"]
          configuration = {
            ingress = {
              fqdn = "app-carina-dev.cae-carina-dev.southeastasia.azurecontainerapps.io"
            }
          }
        }
      }
    }
  }

  override_data {
    target = module.avm.data.azapi_resource.rg
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
    }
  }
}

variables {
  workload                     = "carina"
  environment                  = "dev"
  location                     = "southeastasia"
  resource_group_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  container_app_environment_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.App/managedEnvironments/cae-carina-dev"
  image                        = "ghcr.io/jasrmg/flowtify@sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
  environment_variables = {
    ENVIRONMENT = "dev"
  }
  owner       = "jasrmg"
  cost_center = "portfolio"
}

run "builds_the_public_app" {
  command = apply

  assert {
    condition     = output.name == "app-carina-dev"
    error_message = "name should be app-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.App/containerApps/app-carina-dev"
    error_message = "id should come from the container app"
  }

  assert {
    condition     = output.url == "https://app-carina-dev.cae-carina-dev.southeastasia.azurecontainerapps.io"
    error_message = "url should come from the container app ingress"
  }
}

run "rejects_an_image_tag" {
  command = plan

  variables {
    image = "ghcr.io/jasrmg/flowtify:v1.1.0"
  }

  expect_failures = [var.image]
}

run "rejects_a_bad_environment_id" {
  command = plan

  variables {
    container_app_environment_id = "cae-carina-dev"
  }

  expect_failures = [var.container_app_environment_id]
}

run "adds_a_preview_suffix_to_the_name" {
  command = apply

  variables {
    name_suffix  = "pr16"
    min_replicas = 0
    max_replicas = 2
  }

  assert {
    condition     = output.name == "app-carina-dev-pr16"
    error_message = "preview name should be app-<workload>-<environment>-<suffix>"
  }
}

run "rejects_max_replicas_below_min_replicas" {
  command = plan

  variables {
    min_replicas = 2
    max_replicas = 1
  }

  expect_failures = [var.max_replicas]
}

run "accepts_an_internal_prometheus_port" {
  command = apply

  variables {
    workload         = "prometheus"
    target_port      = 9090
    external_enabled = false
  }

  assert {
    condition     = output.name == "app-prometheus-dev"
    error_message = "internal name should still be app-<workload>-<environment>"
  }
}

run "rejects_a_bad_target_port" {
  command = plan

  variables {
    target_port = 0
  }

  expect_failures = [var.target_port]
}