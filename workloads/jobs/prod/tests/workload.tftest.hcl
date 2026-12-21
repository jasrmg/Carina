# tests for the jobs prod workload using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod"
    }
  }

  override_resource {
    target = module.storage_account.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Storage/storageAccounts/stjobsprod"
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
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Web/serverfarms/asp-jobs-prod"
    }
  }

  override_resource {
    target = module.function_app.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Web/sites/func-jobs-prod"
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
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Network/privateEndpoints/pe-jobs-prod-blob"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Network/networkInterfaces/nic-pe-jobs-prod-blob"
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
        private_ip_addresses = ["10.20.2.8"]
      }
    }
  }

  override_resource {
    target = module.private_endpoint_sites.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Network/privateEndpoints/pe-jobs-prod-sites"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-jobs-prod/providers/Microsoft.Network/networkInterfaces/nic-pe-jobs-prod-sites"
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
        private_ip_addresses = ["10.20.2.9"]
      }
    }
  }
}

variables {
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod/subnets/private-endpoints"
}

run "builds_the_function_and_lands_the_endpoints_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-jobs-prod"
    error_message = "rg name should be rg-jobs-prod"
  }

  assert {
    condition     = output.storage_account_name == "stjobsprod"
    error_message = "storage name should be stjobsprod"
  }

  assert {
    condition     = output.function_app_name == "func-jobs-prod"
    error_message = "function app name should be func-jobs-prod"
  }

  assert {
    condition     = output.private_endpoint_blob_name == "pe-jobs-prod-blob"
    error_message = "storage private endpoint name should be pe-jobs-prod-blob"
  }

  assert {
    condition     = output.private_endpoint_sites_name == "pe-jobs-prod-sites"
    error_message = "function private endpoint name should be pe-jobs-prod-sites"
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
