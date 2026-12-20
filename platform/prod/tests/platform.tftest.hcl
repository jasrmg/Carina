# tests for the prod platform using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod"
    }
  }

  override_resource {
    target = module.network.module.avm.azapi_resource.vnet
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-prod/providers/Microsoft.Network/virtualNetworks/vnet-carina-prod"
    }
  }
}

run "outputs_the_network_contract" {
  command = apply

  assert {
    condition     = module.resource_group.name == "rg-carina-prod"
    error_message = "rg name is wrong"
  }

  assert {
    condition     = module.network.name == "vnet-carina-prod"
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
}