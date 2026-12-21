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

The wrappers use the `azapi` provider because the current Azure Verified Modules do. Local modules are not version tagged. External modules are pinned exactly.

## Consequences

A version bump is a deliberate pull request. Tests mock `azapi` and assert wrapper outputs. Hand-written `azurerm` resources stay out of the wrappers unless a later decision replaces this one.
