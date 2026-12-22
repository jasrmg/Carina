# tests for the api management module using mock azure providers

mock_provider "azurerm" {
  override_resource {
    target = module.avm.azurerm_api_management.this
    values = {
      id                     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.ApiManagement/service/apim-carina-dev"
      gateway_url            = "https://apim-carina-dev.azure-api.net"
      management_api_url     = "https://apim-carina-dev.management.azure-api.net"
      developer_portal_url   = "https://apim-carina-dev.developer.azure-api.net"
      gateway_regional_url   = "https://apim-carina-dev-southeastasia.regional.azure-api.net"
      portal_url             = "https://apim-carina-dev.portal.azure-api.net"
      scm_url                = "https://apim-carina-dev.scm.azure-api.net"
      additional_location    = []
      certificate            = []
      hostname_configuration = []
      private_ip_addresses   = []
      public_ip_addresses    = []
      identity               = []
      tenant_access          = []
    }
  }
}

mock_provider "azapi" {}

variables {
  workload          = "carina"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  publisher_name    = "Carina"
  publisher_email   = "portfolio@example.com"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_consumption_service" {
  command = apply

  assert {
    condition     = output.name == "apim-carina-dev"
    error_message = "name should be apim-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.ApiManagement/service/apim-carina-dev"
    error_message = "id should come from the api management service"
  }

  assert {
    condition     = output.gateway_url == "https://apim-carina-dev.azure-api.net"
    error_message = "gateway url should come from the api management service"
  }
}

run "rejects_a_bad_publisher_email" {
  command = plan

  variables {
    publisher_email = "not-an-email"
  }

  expect_failures = [var.publisher_email]
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}
