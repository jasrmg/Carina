# tests for the reports dev workload using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-reports-dev"
    }
  }
}

run "builds_storage_with_no_subnet_id" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-reports-dev"
    error_message = "rg name should be rg-reports-dev"
  }

  assert {
    condition     = output.storage_account_name == "streportsdev"
    error_message = "storage name should be streportsdev"
  }
}