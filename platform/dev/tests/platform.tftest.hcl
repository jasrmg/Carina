# tests for the dev platform using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
    }
  }

  override_resource {
    target = module.network.module.avm.azapi_resource.vnet
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev"
    }
  }

  override_resource {
    target = module.network_security_group_container_apps.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-container-apps"
    }
  }

  override_resource {
    target = module.network_security_group_private_endpoints.module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-private-endpoints"
    }
  }
}

run "outputs_the_network_contract" {
  command = apply

  assert {
    condition     = module.resource_group.name == "rg-carina-dev"
    error_message = "rg name is wrong"
  }

  assert {
    condition     = module.network.name == "vnet-carina-dev"
    error_message = "vnet name is wrong"
  }

  assert {
    condition     = output.virtual_network_id != ""
    error_message = "vnet id should be set"
  }

  assert {
    condition     = sort(keys(output.subnet_ids)) == sort(["container-apps", "private-endpoints"])
    error_message = "subnet id map should hold container-apps and private-endpoints"
  }

  assert {
    condition     = module.network_security_group_container_apps.name == "nsg-carina-dev-container-apps"
    error_message = "container-apps nsg name is wrong"
  }

  assert {
    condition     = module.network_security_group_private_endpoints.name == "nsg-carina-dev-private-endpoints"
    error_message = "private-endpoints nsg name is wrong"
  }
}