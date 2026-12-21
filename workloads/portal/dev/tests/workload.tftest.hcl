# tests for the portal dev workload using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev"
    }
  }

  override_resource {
    target = module.app_service_plan.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/serverfarms/asp-portal-dev"
    }
  }

  override_resource {
    target = module.app_service.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Web/sites/app-portal-dev"
    }
  }

  override_resource {
    target = module.private_endpoint.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Network/privateEndpoints/pe-portal-dev"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-portal-dev/providers/Microsoft.Network/networkInterfaces/nic-pe-portal-dev"
            }
          ]
        }
      }
    }
  }

  override_data {
    target = module.private_endpoint.module.avm.data.azapi_resource.network_interface
    values = {
      output = {
        private_ip_addresses = ["10.10.2.4"]
      }
    }
  }
}

variables {
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
}

run "builds_the_app_and_lands_the_endpoint_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-portal-dev"
    error_message = "rg name should be rg-portal-dev"
  }

  assert {
    condition     = output.app_service_plan_name == "asp-portal-dev"
    error_message = "plan name should be asp-portal-dev"
  }

  assert {
    condition     = output.app_service_name == "app-portal-dev"
    error_message = "app name should be app-portal-dev"
  }

  assert {
    condition     = output.private_endpoint_name == "pe-portal-dev"
    error_message = "private endpoint name should be pe-portal-dev"
  }

  assert {
    condition     = output.private_endpoint_subnet_id == var.subnet_id
    error_message = "private endpoint should use the platform subnet id"
  }
}

run "rejects_an_empty_subnet_id" {
  command = plan

  variables {
    subnet_id = ""
  }

  expect_failures = [var.subnet_id]
}

run "rejects_a_vnet_id" {
  command = plan

  variables {
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev"
  }

  expect_failures = [var.subnet_id]
}
