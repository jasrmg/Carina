# tests for the lyra monitoring apps using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.prometheus.module.avm.azapi_resource.container_app
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev/providers/Microsoft.App/containerApps/app-prometheus-dev"
      output = {
        properties = {
          customDomainVerificationId = "mock-verification"
          latestReadyRevisionName    = "app-prometheus-dev--mock"
          latestRevisionName         = "app-prometheus-dev--mock"
          outboundIpAddresses        = ["203.0.113.10"]
          configuration = {
            ingress = {
              fqdn = "app-prometheus-dev.internal.cae-flowtify-dev.southeastasia.azurecontainerapps.io"
            }
          }
        }
      }
    }
  }

  override_resource {
    target = module.grafana.module.avm.azapi_resource.container_app
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev/providers/Microsoft.App/containerApps/app-grafana-dev"
      output = {
        properties = {
          customDomainVerificationId = "mock-verification"
          latestReadyRevisionName    = "app-grafana-dev--mock"
          latestRevisionName         = "app-grafana-dev--mock"
          outboundIpAddresses        = ["203.0.113.10"]
          configuration = {
            ingress = {
              fqdn = "app-grafana-dev.cae-flowtify-dev.southeastasia.azurecontainerapps.io"
            }
          }
        }
      }
    }
  }

  override_data {
    target = module.prometheus.module.avm.data.azapi_resource.rg
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev"
    }
  }

  override_data {
    target = module.grafana.module.avm.data.azapi_resource.rg
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev"
    }
  }
}

variables {
  resource_group_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev"
  container_app_environment_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-dev/providers/Microsoft.App/managedEnvironments/cae-flowtify-dev"
  grafana_admin_password       = "test-grafana-password"
}

run "builds_internal_prometheus_and_public_grafana" {
  command = apply

  assert {
    condition     = output.prometheus_name == "app-prometheus-dev"
    error_message = "prometheus name should be app-prometheus-dev"
  }

  assert {
    condition     = output.grafana_name == "app-grafana-dev"
    error_message = "grafana name should be app-grafana-dev"
  }

  assert {
    condition     = output.grafana_url == "https://app-grafana-dev.cae-flowtify-dev.southeastasia.azurecontainerapps.io"
    error_message = "grafana url should come from the public ingress"
  }

  assert {
    condition     = output.prometheus_url == "https://app-prometheus-dev.internal.cae-flowtify-dev.southeastasia.azurecontainerapps.io"
    error_message = "prometheus url should stay on the internal ingress"
  }
}

run "plans_before_the_prometheus_url_is_known" {
  command = plan

  assert {
    condition     = output.grafana_name == "app-grafana-dev"
    error_message = "a first plan should work while the prometheus url is still unknown"
  }
}

run "rejects_an_image_tag" {
  command = plan

  variables {
    prometheus_image = "ghcr.io/jasrmg/lyra-prometheus:latest"
  }

  expect_failures = [var.prometheus_image]
}

run "rejects_the_default_grafana_password" {
  command = plan

  variables {
    grafana_admin_password = "admin"
  }

  expect_failures = [var.grafana_admin_password]
}
