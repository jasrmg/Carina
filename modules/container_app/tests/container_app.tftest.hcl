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