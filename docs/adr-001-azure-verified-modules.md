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

Most wrappers use the `azapi` provider because the current Azure Verified Modules do. The PostgreSQL module `0.3.0` still uses `azurerm` `~> 4.12` plus `azapi`, so that wrapper and the ledger workload roots declare both providers. Local modules are not version tagged. External modules are pinned exactly.

## Consequences

A version bump is a deliberate pull request. Tests mock the providers and assert wrapper outputs. Hand-written `azurerm` resources stay out of the wrappers unless a later decision replaces this one. The PostgreSQL password comes from the environment and is never committed.
