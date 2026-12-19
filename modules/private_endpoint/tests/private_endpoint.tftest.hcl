# tests for the private endpoint module using mock azurerm provider

mock_provider "azurerm" {}

variables {
  workload            = "carina"
  environment         = "dev"
  location            = "southeastasia"
  resource_group_name = "rg-carina-dev"
  subnet_id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
  target_resource_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Storage/storageAccounts/stcarinadev"
  owner               = "jasrmg"
  cost_center         = "portfolio"
}

run "lands_in_the_given_subnet" {
  command = plan

  assert {
    condition     = azurerm_private_endpoint.this.name == "pe-carina-dev"
    error_message = "name should be pe-<workload>-<environment>"
  }

  assert {
    condition     = azurerm_private_endpoint.this.subnet_id == var.subnet_id
    error_message = "private endpoint should use the given subnet id"
  }
}

run "rejects_an_empty_subnet_id" {
  command = plan

  variables {
    subnet_id = ""
  }

  expect_failures = [var.subnet_id]
}

run "rejects_a_vnet_id" {
  command = plan

  variables {
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev"
  }

  expect_failures = [var.subnet_id]
}