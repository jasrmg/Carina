# tests for a flowtify pull request preview using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.container_app.module.avm.azapi_resource.container_app
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev/providers/Microsoft.App/containerApps/app-flowtify-dev-pr16"
      output = {
        properties = {
          customDomainVerificationId = "mock-verification"
          latestReadyRevisionName    = "app-flowtify-dev-pr16--mock"
          latestRevisionName         = "app-flowtify-dev-pr16--mock"
          outboundIpAddresses        = ["203.0.113.10"]
          configuration = {
            ingress = {
              fqdn = "app-flowtify-dev-pr16.cae-flowtify-dev.southeastasia.azurecontainerapps.io"
            }
          }
        }
      }
    }
  }

  override_data {
    target = module.container_app.module.avm.data.azapi_resource.rg
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev"
    }
  }
}

variables {
  pull_request_number          = 16
  resource_group_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev"
  container_app_environment_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev/providers/Microsoft.App/managedEnvironments/cae-flowtify-dev"
  image                        = "ghcr.io/jasrmg/flowtify@sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"
  firebase_api_key             = "test-firebase-api-key"
  firebase_auth_domain         = "flowtify-azure.firebaseapp.com"
  firebase_project_id          = "flowtify-azure"
  firebase_storage_bucket      = "flowtify-azure.firebasestorage.app"
  firebase_messaging_sender_id = "000000000000"
  firebase_app_id              = "1:000000000000:web:test"
  cloudinary_upload_preset     = "flowtify"
  cloudinary_cloud_name        = "testcloud"
  openweather_api_key          = "test-openweather-key"
}

run "builds_a_preview_app_in_the_dev_environment" {
  command = apply

  assert {
    condition     = output.container_app_name == "app-flowtify-dev-pr16"
    error_message = "preview name should be app-flowtify-dev-pr<n>"
  }

  assert {
    condition     = output.container_app_url == "https://app-flowtify-dev-pr16.cae-flowtify-dev.southeastasia.azurecontainerapps.io"
    error_message = "preview url should come from the app ingress"
  }
}

run "rejects_an_image_tag" {
  command = plan

  variables {
    image = "ghcr.io/jasrmg/flowtify:v1.1.0"
  }

  expect_failures = [var.image]
}