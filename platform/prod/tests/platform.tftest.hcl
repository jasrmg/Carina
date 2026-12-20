# tests for the prod platform using mock azurerm provider

mock_provider "azapi" {}

mock_provider "azurerm" {}

run "outputs_the_network_contract" {
  command = apply

  assert {
    condition     = module.resource_group.name == "rg-carina-prod"
    error_message = "rg name is wrong"
  }

  assert {
    condition     = module.network.name == "vnet-carina-prod"
    error_message = "rg name is wrong"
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