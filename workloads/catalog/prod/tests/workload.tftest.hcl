# tests for the catalog prod workload using mock azure providers

mock_provider "azurerm" {
  override_resource {
    target = module.mysql.module.avm.azurerm_mysql_flexible_server.this
    values = {
      id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-catalog-prod/providers/Microsoft.DBforMySQL/flexibleServers/mysql-catalog-prod"
      fqdn = "mysql-catalog-prod.mysql.database.azure.com"
    }
  }
}

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-catalog-prod"
    }
  }

  override_resource {
    target = module.private_endpoint.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-catalog-prod/providers/Microsoft.Network/privateEndpoints/pe-catalog-prod"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-catalog-prod/providers/Microsoft.Network/networkInterfaces/nic-pe-catalog-prod"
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
        private_ip_addresses = ["10.20.2.7"]
      }
    }
  }
}

variables {
  subnet_id              = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod/subnets/private-endpoints"
  administrator_password = "CarinaTest1"
}

run "builds_mysql_and_lands_the_endpoint_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-catalog-prod"
    error_message = "rg name should be rg-catalog-prod"
  }

  assert {
    condition     = output.mysql_name == "mysql-catalog-prod"
    error_message = "mysql name should be mysql-catalog-prod"
  }

  assert {
    condition     = output.mysql_fqdn == "mysql-catalog-prod.mysql.database.azure.com"
    error_message = "mysql fqdn should come from the server"
  }

  assert {
    condition     = output.private_endpoint_name == "pe-catalog-prod"
    error_message = "private endpoint name should be pe-catalog-prod"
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
