# tests for the reports prod workload using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.resource_group.module.avm.azapi_resource.this[0]
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-reports-prod"
    }
  }
}

run "builds_storage_with_no_subnet_id" {
  command = apply

  assert {
    condition     = output.resource_group_name == "rg-reports-prod"
    error_message = "rg name should be rg-reports-prod"
  }

  assert {
    condition     = output.storage_account_name == "streportsprod"
    error_message = "storage name should be streportsprod"
  }
}