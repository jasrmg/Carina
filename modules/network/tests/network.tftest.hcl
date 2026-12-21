# tests for the network module using mock azapi provider

mock_provider "azapi" {
  override_resource {
    target = module.avm.azapi_resource.vnet
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/virtualNetworks/vnet-carina-dev"
    }
  }
}

variables {
  workload          = "carina"
  environment       = "dev"
  location          = "southeastasia"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev"
  address_space     = ["10.10.0.0/16"]
  owner             = "jasrmg"
  cost_center       = "portfolio"
  subnets = {
    container-apps = {
      address_prefixes = ["10.10.0.0/23"]
      delegation = {
        name         = "container-apps"
        service_name = "Microsoft.App/environments"
        actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
      }
    }
    private-endpoints = {
      address_prefixes = ["10.10.2.0/24"]
    }
  }
}

run "builds_the_name_and_standard_tags" {
  command = apply

  assert {
    condition     = output.name == "vnet-carina-dev"
    error_message = "name should be vnet-<workload>-<environment>"
  }

  assert {
    condition = output.tags == tomap({
      owner       = "jasrmg"
      environment = "dev"
      cost_center = "portfolio"
      managed_by  = "terraform"
    })
    error_message = "standard tags are wrong"
  }
}

run "creates_the_named_subnets" {
  command = apply

  assert {
    condition     = contains(module.avm.subnets["container-apps"].address_prefixes, "10.10.0.0/23")
    error_message = "container-apps prefix is wrong"
  }

  assert {
    condition     = contains(module.avm.subnets["private-endpoints"].address_prefixes, "10.10.2.0/24")
    error_message = "private-endpoints prefix is wrong"
  }

  assert {
    condition     = module.avm.subnets["container-apps"].resource.body.properties.delegations[0].properties.serviceName == "Microsoft.App/environments"
    error_message = "container-apps should be delegated to container apps"
  }

  assert {
    condition     = length(try(module.avm.subnets["private-endpoints"].resource.body.properties.delegations, [])) == 0
    error_message = "private-endpoints should have no delegation"
  }
}

run "associates_a_network_security_group" {
  command = apply

  variables {
    subnets = {
      container-apps = {
        address_prefixes = ["10.10.0.0/23"]
        delegation = {
          name         = "container-apps"
          service_name = "Microsoft.App/environments"
          actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
        network_security_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-container-apps"
      }
      private-endpoints = {
        address_prefixes                  = ["10.10.2.0/24"]
        network_security_group_id         = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-private-endpoints"
        private_endpoint_network_policies = "Enabled"
      }
    }
  }

  assert {
    condition     = module.avm.subnets["container-apps"].resource.body.properties.networkSecurityGroup.id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-carina-dev/providers/Microsoft.Network/networkSecurityGroups/nsg-carina-dev-container-apps"
    error_message = "container-apps should use the given network security group"
  }

  assert {
    condition     = module.avm.subnets["private-endpoints"].resource.body.properties.privateEndpointNetworkPolicies == "Enabled"
    error_message = "private-endpoints should enforce network security group rules"
  }
}

run "rejects_a_network_security_group_name" {
  command = plan

  variables {
    subnets = {
      container-apps = {
        address_prefixes          = ["10.10.0.0/23"]
        network_security_group_id = "nsg-carina-dev-container-apps"
      }
    }
  }

  expect_failures = [var.subnets]
}

run "rejects_an_unknown_environment" {
  command = plan

  variables {
    environment = "qa"
  }

  expect_failures = [var.environment]
}

run "rejects_a_bad_address_space" {
  command = plan

  variables {
    address_space = ["not-a-cidr"]
  }

  expect_failures = [var.address_space]
}

run "rejects_an_empty_subnet_map" {
  command = plan

  variables {
    subnets = {}
  }

  expect_failures = [var.subnets]
}

run "rejects_a_resource_group_name" {
  command = plan

  variables {
    resource_group_id = "rg-carina-dev"
  }

  expect_failures = [var.resource_group_id]
}