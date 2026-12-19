# tests for the network module using mock azurerm provider

mock_provider "azurerm" {}

variables {
    workload            = "carina"
    environment         = "dev"
    location            = "southeastasia"
    resource_group_name = "rg-carina-dev"
    address_space       = ["10.10.0.0/16"]
    owner               = "jasrmg"
    cost_center         = "portfolio"
    subnets = {
        container-apps = {
            address_prefixes = ["10.10.0.0/23"]
            delegation = {
                name            = "container-apps"
                service_name    = "Microsoft.App/environments"
                actions         = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
            }
        }
        private-endpoints = {
            address_prefixes = ["10.10.2.0/24"]
        }
    }
}

run "builds_the_name_and_standard_tags" {
    command = plan

    assert {
        condition       = azurerm_virtual_network.this.name == "vnet-carina-dev"
        error_message = "name should be vnet-<workload>-<environment>"
    }

    assert {
        condition = azurerm_virtual_network.this.tags == tomap({
            owner       = "jasrmg"
            environment = "dev"
            cost_center = "portfolio"
            managed_by  = "terraform"
        })
        error_message = "standard tags are wrong"
    }
}

run "creates_the_named_subnets" {
    command = plan

    assert {
        condition       = azurerm_subnet.this["container-apps"].address_prefixes == tolist(["10.10.0.0/23"])
        error_message = "container-apps prefix is wrong"
    }

    assert {
        condition       = azurerm_subnet.this["private-endpoints"].address_prefixes == tolist(["10.10.2.0/24"])
        error_message   = "private-endpoints prefix is wrong"
    }

    assert {
        condition       = azurerm_subnet.this["container-apps"].delegation[0].service_delegation[0].name == "Microsoft.App/environments"
        error_message   = "container-apps should be delegated to container apps"
    }

    assert {
        condition       = length(azurerm_subnet.this["private-endpoints].delegation) == 0
        error_message   = "private-endpoints should have no delegation"
    }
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