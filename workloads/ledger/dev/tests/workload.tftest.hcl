# tests for the ledger dev workload using mock azure providers

mock_provider "azurerm" {
  override_resource {
    target = module.postgresql.module.avm.azurerm_postgresql_flexible_server.this
    values = {
      id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ledger-dev/providers/Microsoft.DBforPostgreSQL/flexibleServers/psql-ledger-dev"
      fqdn = "psql-ledger-dev.postgres.database.azure.com"
    }
  }
}

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ledger-dev"
    }
  }

  override_resource {
    target = module.private_endpoint.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ledger-dev/providers/Microsoft.Network/privateEndpoints/pe-ledger-dev"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ledger-dev/providers/Microsoft.Network/networkInterfaces/nic-pe-ledger-dev"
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
        private_ip_addresses = ["10.10.2.5"]
      }
    }
  }
}

variables {
  subnet_id              = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
  administrator_password = "CarinaTest1"
}

run "builds_postgresql_and_lands_the_endpoint_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-ledger-dev"
    error_message = "rg name should be rg-ledger-dev"
  }

  assert {
    condition     = output.postgresql_name == "psql-ledger-dev"
    error_message = "postgresql name should be psql-ledger-dev"
  }

  assert {
    condition     = output.postgresql_fqdn == "psql-ledger-dev.postgres.database.azure.com"
    error_message = "postgresql fqdn should come from the server"
  }

  assert {
    condition     = output.private_endpoint_name == "pe-ledger-dev"
    error_message = "private endpoint name should be pe-ledger-dev"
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

run "rejects_a_short_password" {
  command = plan

  variables {
    administrator_password = "short"
  }

  expect_failures = [var.administrator_password]
}
