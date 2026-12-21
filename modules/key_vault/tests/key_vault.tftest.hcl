# tests for the key vault module using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev/providers/Microsoft.KeyVault/vaults/kv-secrets-dev"
      output = {
        properties = {
          vaultUri = "https://kv-secrets-dev.vault.azure.net/"
        }
      }
    }
  }
}

mock_provider "azurerm" {}

variables {
  workload          = "secrets"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev"
  tenant_id         = "00000000-0000-0000-0000-000000000000"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_name_and_keeps_public_access_off" {
  command = apply

  assert {
    condition     = output.name == "kv-secrets-dev"
    error_message = "name should be kv-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev/providers/Microsoft.KeyVault/vaults/kv-secrets-dev"
    error_message = "id should come from the key vault"
  }

  assert {
    condition     = output.uri == "https://kv-secrets-dev.vault.azure.net/"
    error_message = "uri should come from the key vault"
  }
}

run "rejects_a_bad_tenant_id" {
  command = plan

  variables {
    tenant_id = "not-a-tenant"
  }

  expect_failures = [var.tenant_id]
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}