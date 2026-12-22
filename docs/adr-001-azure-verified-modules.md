# ADR 001: wrap Azure Verified Modules

## Status

Accepted, 2026-12-21.

## Context

Carina is a small Azure landing zone. Large teams do not copy Microsoft resource code into every repository. They pin Azure Verified Modules and wrap them with local names, tags, and input checks.

## Decision

Every Azure resource in Carina is created by a thin local module under `modules/`. Each wrapper pins one Azure Verified Module version, sets `enable_telemetry = false`, and keeps Carina's naming and tags.

Pinned modules:

| Wrapper | Azure Verified Module | Version |
| --- | --- | --- |
| `modules/resource_group` | `Azure/avm-res-resources-resourcegroup/azurerm` | `0.5.0` |
| `modules/network` | `Azure/avm-res-network-virtualnetwork/azurerm` | `0.23.0` |
| `modules/network_security_group` | `Azure/avm-res-network-networksecuritygroup/azurerm` | `0.7.0` |
| `modules/storage_account` | `Azure/avm-res-storage-storageaccount/azurerm` | `0.11.2` |
| `modules/private_endpoint` | `Azure/avm-res-network-privateendpoint/azurerm` | `0.3.1` |
| `modules/app_service_plan` | `Azure/avm-res-web-serverfarm/azurerm` | `2.1.0` |
| `modules/app_service` | `Azure/avm-res-web-site/azurerm` | `0.25.1` |
| `modules/postgresql` | `Azure/avm-res-dbforpostgresql-flexibleserver/azurerm` | `0.3.0` |
| `modules/key_vault` | `Azure/avm-res-keyvault-vault/azurerm` | `0.13.2` |
| `modules/mysql` | `Azure/avm-res-dbformysql-flexibleserver/azurerm` | `0.1.9` |
| `modules/function_app` | `Azure/avm-res-web-site/azurerm` | `0.25.1` |
| `modules/firewall` | `Azure/avm-res-network-azurefirewall/azurerm` | `0.5.0` |
| `modules/waf_policy` | `Azure/avm-res-network-applicationgatewaywebapplicationfirewallpolicy/azurerm` | `0.3.0` |
| `modules/api_management` | `Azure/avm-res-apimanagement-service/azurerm` | `0.10.0` |
| `modules/log_analytics` | `Azure/avm-res-operationalinsights-workspace/azurerm` | `0.8.0` |
| `modules/container_app_environment` | `Azure/avm-res-app-managedenvironment/azurerm` | `0.6.0` |
| `modules/container_app` | `Azure/avm-res-app-containerapp/azurerm` | `0.10.0` |

Most wrappers use the `azapi` provider because the current Azure Verified Modules do. PostgreSQL `0.3.0`, Key Vault `0.13.2`, and MySQL `0.1.9` still use `azurerm` `~> 4.12` plus `azapi`, so those wrappers and the ledger, secrets, and catalog workload roots declare both providers. The function app reuses the same web-site module as the app service, with `kind = "functionapp"`, and declares only `azapi`. The firewall wrapper declares only `azapi`. The WAF policy and API Management wrappers declare `azurerm` and `azapi`. Log Analytics and the Container Apps environment declare `azapi` and `time`. The container app declares only `azapi`. The Flowtify workload roots declare `azapi` and `time`. Local modules are not version tagged. External modules are pinned exactly.

Firewall, the WAF policy, and API Management are platform modules. Nothing in `platform/` calls them, so a later apply does not create them. The firewall wrapper uses the Basic SKU and no availability zones. The WAF wrapper is the policy, with OWASP 3.2 in Prevention mode, and does not create an Application Gateway. API Management uses `Consumption_0` instead of the module default `Developer_1`. The publisher email comes from the environment and is never committed.

## Consequences

A version bump is a deliberate pull request. Tests mock the providers and assert wrapper outputs. Hand-written `azurerm` resources stay out of the wrappers unless a later decision replaces this one. The PostgreSQL and MySQL passwords come from the environment and are never committed. The Key Vault tenant id stays a dummy value until an Azure account exists. The Flowtify image digest and the nine app config values come from the environment at apply time and are never committed.
