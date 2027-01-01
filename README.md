# Carina

[![License: MIT](https://img.shields.io/badge/license-MIT-blue?style=for-the-badge)](LICENSE)

[![Carina, the platform layer and the workload layer joined by subnet ids](docs/carina-landing-zone.svg)](docs/carina-landing-zone.svg)

Carina is an Azure landing zone written in Terraform. It has two layers. The platform layer owns the shared foundation: management groups, policy, and a hub and spoke network. A workload layer sits on top, and each workload is a separate Terraform state that asks the platform for what it needs.

The two layers meet at one point, the subnet id. The platform outputs the virtual network id and a map of subnet ids. A workload that needs the network, such as a container app or a private endpoint, takes a subnet id and lands in that subnet. A workload with no network of its own, such as a storage account or a managed identity, leaves the subnet id out. Both still live in the landing zone's subscription, so the same policy and tags apply.

Carina provisions the Azure landing zone that hosts the apps [Sirius](https://github.com/jasrmg/Sirius) builds. Sirius produces an image and promotes the same digest through each environment. The app repository deploys that digest onto the Container Apps environment Carina creates. Vercel stays the live Flowtify site.

## Status

`platform/dev` is applied. Pull requests plan the listed folders and comment the result. A merge to `main` applies after the `terraform` environment approval. Offline checks still run on every pull request:

- `terraform fmt -check`
- `terraform init -backend=false`
- `terraform validate`
- `tflint`
- a security scan of the configuration
- `terraform test` with a mock provider

The Flowtify workload creates the resource group, logs, and Container Apps environment. The Flowtify workflow deploys the app onto that environment. The Lyra workload places Prometheus and Grafana beside that app. Pull requests plan `platform/dev`, `workloads/flowtify/dev`, and `workloads/lyra/dev`.

## Layout

| Path | What it holds |
| --- | --- |
| `modules/` | Thin local modules. Each one wraps an [Azure Verified Module](https://azure.github.io/Azure-Verified-Modules/) with Carina's names, tags, and input checks. Firewall, the WAF policy, and API Management are written and left uncalled. |
| `platform/` | The platform layer. One folder per environment, `dev` and `prod`, each with its own state. Each subnet has its own network security group. The private-endpoints group allows HTTPS, PostgreSQL, and MySQL from inside the VNet. |
| `workloads/` | The workload layer. One folder per request, each with its own state. Current requests are `reports`, `flowtify`, `lyra`, `portal`, `ledger`, `secrets`, `catalog`, and `jobs`. Flowtify asks for a Container Apps environment on the platform `container-apps` subnet. The Flowtify workflow deploys the app onto that environment. Lyra places Prometheus and Grafana in that same environment. |
| `docs/` | The diagram and the decision records. |

## How it is built

- **Folders for environments.** `dev` and `prod` call the same modules with different inputs and keep separate states. Terraform workspaces are not used for long-lived environments, because they share one backend and one set of credentials.
- **Pinned versions.** The Terraform binary is pinned in `.terraform-version`, every provider and registry module to an exact version, and each root module commits its `.terraform.lock.hcl`.
- **Local wrappers.** Carina calls Azure Verified Modules through modules in `modules/` and does not copy their code. The pins are recorded in `docs/adr-001-azure-verified-modules.md`.
- **Generated module docs.** `terraform-docs` writes the inputs and outputs into each module, platform, and workload `README.md`.
- **No secrets in the repository.** Inputs are not secret. Anything secret comes from the environment or Azure Key Vault. State can contain secret values in plain text, so it never goes in git and will live in a locked-down Azure Storage account.
- **Checks before commit.** `.pre-commit-config.yaml` runs the formatter, the validator, `tflint`, `terraform-docs`, and Trivy on staged files.

## Run the checks locally

Install the tools once:

```
brew install tenv
```

```
brew install --cask terraform-linters/tap/tflint
```

```
brew install terraform-docs trivy
```

Then, from the repository root:

```
tenv tf install
```

```
terraform fmt -check -recursive
```

On a machine with Python, `pre-commit install` turns the hooks on for this clone.

## License

[MIT](LICENSE).
