# tests for the flowtify prod workload using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-prod"
    }
  }

  override_resource {
    target = module.private_endpoint.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-prod/providers/Microsoft.Network/privateEndpoints/pe-flowtify-prod"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-flowtify-prod/providers/Microsoft.Network/networkInterfaces/nic-pe-flowtify-prod"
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
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod/subnets/private-endpoints"
}

run "builds_storage_and_lands_the_endpoint_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-flowtify-prod"
    error_message = "rg name should be rg-flowtify-prod"
  }

  assert {
    condition     = output.storage_account_name == "stflowtifyprod"
    error_message = "storage name should be stflowtifyprod"
  }

  assert {
    condition     = output.private_endpoint_name == "pe-flowtify-prod"
    error_message = "private endpoint name should be pe-flowtify-prod"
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
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod"
  }

  expect_failures = [var.subnet_id]
}