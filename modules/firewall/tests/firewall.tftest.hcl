# tests for the firewall module using mock azure providers

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/azureFirewalls/afw-carina-dev"
      output = {
        properties = {
          ipConfigurations = [
            {
              name = "default"
              properties = {
                privateIPAddress = "10.10.0.4"
              }
            }
          ]
          additionalProperties = {}
          threatIntelMode      = "Alert"
        }
      }
    }
  }
}

variables {
  workload             = "carina"
  environment          = "dev"
  location             = "southeastasia"
  resource_group_id    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  subnet_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/AzureFirewallSubnet"
  public_ip_address_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/publicIPAddresses/pip-carina-dev"
  owner                = "jasrmg"
  cost_center          = "portfolio"
}

run "builds_the_basic_firewall" {
  command = apply

  assert {
    condition     = output.name == "afw-carina-dev"
    error_message = "name should be afw-<workload>-<environment>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/azureFirewalls/afw-carina-dev"
    error_message = "id should come from the firewall"
  }

  assert {
    condition     = output.private_ip_address == "10.10.0.4"
    error_message = "private ip should come from the firewall"
  }
}

run "rejects_a_subnet_that_is_not_the_firewall_subnet" {
  command = plan

  variables {
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev/subnets/private-endpoints"
  }

  expect_failures = [var.subnet_id]
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}
