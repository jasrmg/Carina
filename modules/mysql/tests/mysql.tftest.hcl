# tests for the mysql module using mock azure providers

mock_provider "azurerm" {
  override_resource {
    target = module.avm.azurerm_mysql_flexible_server.this
    values = {
      id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-catalog-dev/providers/Microsoft.DBforMySQL/flexibleServers/mysql-catalog-dev"
      fqdn = "mysql-catalog-dev.mysql.database.azure.com"
    }
  }
}

mock_provider "azapi" {}

variables {
  workload               = "catalog"
  environment            = "dev"
  location               = "southeastasia"
  resource_group_name    = "rg-catalog-dev"
  administrator_password = "CarinaTest1"
  owner                  = "jasrmg"
  cost_center            = "portfolio"
}

run "builds_the_name" {
  command = apply

  assert {
    condition     = output.name == "mysql-catalog-dev"
    error_message = "name should be mysql-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-catalog-dev/providers/Microsoft.DBforMySQL/flexibleServers/mysql-catalog-dev"
    error_message = "id should come from the mysql server"
  }
}

run "rejects_a_short_password" {
  command = plan

  variables {
    administrator_password = "short"
  }

  expect_failures = [var.administrator_password]
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}