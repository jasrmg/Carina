# tests for the rg module using mock azurerm provider

mock_provider "azurerm" {}

variables {
  workload    = "flowtify"
  environment = "dev"
  location    = "southeastasia"
  owner       = "jasrmg"
  cost_center = "portfolio"
}

run "builds_the_name_and_standard_tags" {
  command = plan

  assert {
    condition     = azurerm_resource_group.this.name == "rg-flowtify-dev"
    error_message = "name should be rg-<workload>-<environment>"
  }

  assert {
    condition = azurerm_resource_group.this.tags == tomap({
      owner       = "jasrmg"
      environment = "dev"
      cost_center = "portfolio"
      managed_by  = "terraform"
    })

    error_message = "standard tags are wrong"
  }
}

run "adds_extra_tags_and_the_standard_tags_win" {
  command = plan

  variables {
    tags = {
      team        = "platform"
      environment = "hacked"
    }
  }

  assert {
    condition     = azurerm_resource_group.this.tags["team"] == "platform"
    error_message = "extra tag was dropped"
  }

  assert {
    condition     = azurerm_resource_group.this.tags["environment"] == "dev"
    error_message = "extra tag overrode a standard tag"
  }
}

run "accepts_digits_in_the_workload" {
  command = plan

  variables {
    workload = "app2"
  }

  assert {
    condition     = azurerm_resource_group.this.name == "rg-app2-dev"
    error_message = "digits in the workload should be allowed"
  }
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}

run "rejects_an_unknown_location" {
  command = plan

  variables {
    location = "westeurope"
  }

  expect_failures = [var.location]
}

run "rejects_an_uppercase_workload" {
  command = plan

  variables {
    workload = "Flowtify"
  }

  expect_failures = [var.workload]
}

run "rejects_an_empty_owner" {
  command = plan

  variables {
    owner = "  "
  }

  expect_failures = [var.owner]
}