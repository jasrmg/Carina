# tests for the storage account module using mock azurerm provider

mock_provider "azurerm" {}

variables {
  workload            = "carina"
  environment         = "dev"
  location            = "southeastasia"
  resource_group_name = "rg-carina-dev"
  owner               = "jasrmg"
  cost_center         = "portfolio"
}

run "builds_the_name_and_standard_tags" {
  command = plan

  assert {
    condition     = azurerm_storage_account.this.name == "stcarinadev"
    error_message = "name should be st<workload><environment>"
  }

  assert {
    condition     = azurerm_storage_account.this.allow_nested_items_to_be_public == false
    error_message = "public nested items should be off"
  }

  assert {
    condition = azurerm_storage_account.this.tags == tomap({
      owner       = "jasrmg"
      environment = "dev"
      cost_center = "portfolio"
      managed_by  = "terraform"
    })
    error_message = "standard tags are wrong"
  }
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}