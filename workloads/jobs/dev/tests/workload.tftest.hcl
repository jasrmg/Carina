# tests for the jobs dev workload using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev"
    }
  }

  override_resource {
    target = module.storage_account.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Storage/storageAccounts/stjobsdev"
    }
  }

  override_data {
    target = module.storage_account.module.avm.module.role_assignments.module.interfaces.data.azapi_resource_list.role_definitions[0]
    values = {
      output = {
        results = [
          {
            id        = "/subscriptions/00000000-0000-0000-0000-000000000000/providers/Microsoft.Authorization/roleDefinitions/b7e6dc6d-f1e8-4753-8033-0f276bb0955b"
            role_name = "Storage Blob Data Owner"
          }
        ]
      }
    }
  }

  override_resource {
    target = module.app_service_plan.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Web/serverfarms/asp-jobs-dev"
    }
  }

  override_resource {
    target = module.function_app.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Web/sites/func-jobs-dev"
      output = {
        identity = {
          principalId = "11111111-1111-1111-1111-111111111111"
        }
      }
    }
  }

  override_resource {
    target = module.private_endpoint_blob.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Network/privateEndpoints/pe-jobs-dev-blob"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Network/networkInterfaces/nic-pe-jobs-dev-blob"
            }
          ]
        }
      }
    }
  }

  override_data {
    target = module.private_endpoint_blob.module.avm.data.azapi_resource.network_interface
    values = {
      output = {
        private_ip_addresses = ["10.10.2.8"]
      }
    }
  }

  override_resource {
    target = module.private_endpoint_sites.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Network/privateEndpoints/pe-jobs-dev-sites"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-dev/providers/Microsoft.Network/networkInterfaces/nic-pe-jobs-dev-sites"
            }
          ]
        }
      }
    }
  }

  override_data {
    target = module.private_endpoint_sites.module.avm.data.azapi_resource.network_interface
    values = {
      output = {
        private_ip_addresses = ["10.10.2.9"]
      }
    }
  }
}

variables {
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
}

run "builds_the_function_and_lands_the_endpoints_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-jobs-dev"
    error_message = "rg name should be rg-jobs-dev"
  }

  assert {
    condition     = output.storage_account_name == "stjobsdev"
    error_message = "storage name should be stjobsdev"
  }

  assert {
    condition     = output.function_app_name == "func-jobs-dev"
    error_message = "function app name should be func-jobs-dev"
  }

  assert {
    condition     = output.private_endpoint_blob_name == "pe-jobs-dev-blob"
    error_message = "storage private endpoint name should be pe-jobs-dev-blob"
  }

  assert {
    condition     = output.private_endpoint_sites_name == "pe-jobs-dev-sites"
    error_message = "function private endpoint name should be pe-jobs-dev-sites"
  }

  assert {
    condition     = output.private_endpoint_subnet_id == var.subnet_id
    error_message = "private endpoints should use the platform subnet id"
  }
}

run "rejects_an_empty_subnet_id" {
  command = plan

  variables {
    subnet_id = ""
  }

  expect_failures = [var.subnet_id]
}
