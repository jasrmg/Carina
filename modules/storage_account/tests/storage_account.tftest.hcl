# tests for the storage account module using mock azapi provider

mock_provider "azapi" {}

variables {
  workload          = "carina"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  owner             = "jasrmg"
  cost_center       = "portfolio"
}

run "builds_the_name_and_standard_tags" {
  command = apply

  assert {
    condition     = output.name == "stcarinadev"
    error_message = "name should be st<workload><environment>"
  }

  assert {
    condition     = module.avm.resource.body.properties.allowBlobPublicAccess == false
    error_message = "public nested items should be off"
  }

  assert {
    condition = tomap(output.tags) == tomap({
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

run "rejects_a_resource_group_name" {
  command = plan

  variables {
    resource_group_id = "rg-carina-dev"
  }

  expect_failures = [var.resource_group_id]
}