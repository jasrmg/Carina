# tests for the postgresql module using mock azure providers

mock_provider "azurerm" {
  override_resource {
    target = module.avm.azurerm_postgresql_flexible_server.this
    values = {
      id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ledger-dev/providers/Microsoft.DBforPostgreSQL/flexibleServers/psql-ledger-dev"
      fqdn = "psql-ledger-dev.postgres.database.azure.com"
    }
  }
}

mock_provider "azapi" {}

variables {
  workload               = "ledger"
  environment            = "dev"
  location               = "southeastasia"
  resource_group_name    = "rg-ledger-dev"
  administrator_password = "CarinaTest1"
  owner                  = "jasrmg"
  cost_center            = "portfolio"
}

run "builds_the_name" {
  command = apply

  assert {
    condition     = output.name == "psql-ledger-dev"
    error_message = "name should be psql-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ledger-dev/providers/Microsoft.DBforPostgreSQL/flexibleServers/psql-ledger-dev"
    error_message = "id should come from the postgresql server"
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
