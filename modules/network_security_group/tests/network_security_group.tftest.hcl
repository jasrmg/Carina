# tests for the network security group module using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.this
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-container-apps"
    }
  }
}

variables {
  workload          = "carina"
  environment       = "dev"
  role              = "container-apps"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  owner             = "jasrmg"
  cost_center       = "portfolio"
  security_rules = {
    allow_azure_load_balancer = {
      name                       = "AllowAzureLoadBalancerInbound"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "30000-32767"
      source_address_prefix      = "AzureLoadBalancer"
      destination_address_prefix = "*"
    }
  }
}

run "builds_the_name_and_standard_tags" {
  command = apply

  assert {
    condition     = output.name == "nsg-carina-dev-container-apps"
    error_message = "name should be nsg-<workload>-<environment>-<role>"
  }

  assert {
    condition     = output.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-container-apps"
    error_message = "id should come from the network security group"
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

run "rejects_a_bad_rule_priority" {
  command = plan

  variables {
    security_rules = {
      bad = {
        name                       = "BadPriority"
        priority                   = 50
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "VirtualNetwork"
        destination_address_prefix = "*"
      }
    }
  }

  expect_failures = [var.security_rules]
}