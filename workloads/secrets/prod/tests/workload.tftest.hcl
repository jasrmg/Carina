# tests for the secrets prod workload using mock azure providers

mock_provider "azurerm" {}

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-prod"
    }
  }

  override_resource {
    target = module.key_vault.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-prod/providers/Microsoft.KeyVault/vaults/kv-secrets-prod"
      output = {
        properties = {
          vaultUri = "https://kv-secrets-prod.vault.azure.net/"
        }
      }
    }
  }

  override_resource {
    target = module.private_endpoint.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-prod/providers/Microsoft.Network/privateEndpoints/pe-secrets-prod"
      output = {
        properties = {
          networkInterfaces = [
            {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-secrets-prod/providers/Microsoft.Network/networkInterfaces/nic-pe-secrets-prod"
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
        private_ip_addresses = ["10.20.2.6"]
      }
    }
  }
}

variables {
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod/subnets/private-endpoints"
  tenant_id = "00000000-0000-0000-0000-000000000000"
}

run "builds_the_vault_and_lands_the_endpoint_in_the_platform_subnet" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-secrets-prod"
    error_message = "rg name should be rg-secrets-prod"
  }

  assert {
    condition     = output.key_vault_name == "kv-secrets-prod"
    error_message = "key vault name should be kv-secrets-prod"
  }

  assert {
    condition     = output.key_vault_uri == "https://kv-secrets-prod.vault.azure.net/"
    error_message = "key vault uri should come from the vault"
  }

  assert {
    condition     = output.private_endpoint_name == "pe-secrets-prod"
    error_message = "private endpoint name should be pe-secrets-prod"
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