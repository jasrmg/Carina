# tests for the private endpoint module using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/privateEndpoints/pe-carina-dev"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkInterfaces/nic-pe-carina-dev"
            }
          ]
        }
      }
    }
  }

  override_data {
    target = module.avm.data.azapi_resource.network_interface
    values = {
      output = {
        private_ip_addresses = ["10.10.2.4"]
      }
    }
  }
}

variables {
  workload           = "carina"
  environment        = "dev"
  location           = "southeastasia"
  resource_group_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  subnet_id          = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
  target_resource_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Storage/storageAccounts/stcarinadev"
  owner              = "jasrmg"
  cost_center        = "portfolio"
}

run "lands_in_the_given_subnet" {
  command = apply

  assert {
    condition     = output.name == "pe-carina-dev"
    error_message = "name should be pe-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/privateEndpoints/pe-carina-dev"
    error_message = "id should come from the private endpoint"
  }

  assert {
    condition     = output.subnet_id == var.subnet_id
    error_message = "private endpoint should use the given subnet id"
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

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}

run "rejects_a_resource_group_name" {
  command = plan

  variables {
    resource_group_id = "rg-carina-dev"
  }

  expect_failures = [var.resource_group_id]
}