# tests for the secrets dev workload using mock azure providers

mock_provider "azurerm" {}

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev"
    }
  }

  override_resource {
    target = module.key_vault.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev/providers/Microsoft.KeyVault/vaults/kv-secrets-dev"
      output = {
        properties = {
          vaultUri = "https://kv-secrets-dev.vault.azure.net/"
        }
      }
    }
  }

  override_resource {
    target = module.private_endpoint.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev/providers/Microsoft.Network/privateEndpoints/pe-secrets-dev"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-dev/providers/Microsoft.Network/networkInterfaces/nic-pe-secrets-dev"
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
        private_ip_addresses = ["10.10.2.6"]
      }
    }
  }
}

variables {
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
  tenant_id = "00000000-0000-0000-0000-000000000000"
}

run "builds_the_vault_and_lands_the_endpoint_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-secrets-dev"
    error_message = "rg name should be rg-secrets-dev"
  }

  assert {
    condition     = output.key_vault_name == "kv-secrets-dev"
    error_message = "key vault name should be kv-secrets-dev"
  }

  assert {
    condition     = output.key_vault_uri == "https://kv-secrets-dev.vault.azure.net/"
    error_message = "key vault uri should come from the vault"
  }

  assert {
    condition     = output.private_endpoint_name == "pe-secrets-dev"
    error_message = "private endpoint name should be pe-secrets-dev"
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