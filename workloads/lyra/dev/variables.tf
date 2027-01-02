# input variables for the lyra monitoring apps on flowtify dev

variable "location" {
  type        = string
  description = "azure region for the monitoring apps"
  default     = "southeastasia"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the monitoring apps"
  default     = "jasrmg"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the monitoring apps are charged to"
  default     = "portfolio"

  validation {
    condition     = length(trimspace(var.cost_center)) > 0
    error_message = "cost_center must not be empty"
  }
}

variable "resource_group_id" {
  type        = string
  description = "flowtify dev resource group id. empty reads it from flowtify dev state. tests pass a dummy id"
  default     = ""

  validation {
    condition     = var.resource_group_id == "" || can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be empty or a resource group id"
  }
}

variable "container_app_environment_id" {
  type        = string
  description = "flowtify dev container app environment id. empty reads it from flowtify dev state. tests pass a dummy id"
  default     = ""

  validation {
    condition     = var.container_app_environment_id == "" || can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.App/managedEnvironments/.+$", var.container_app_environment_id))
    error_message = "container_app_environment_id must be empty or a container app environment id"
  }
}

variable "state_resource_group" {
  type        = string
  description = "resource group of the terraform state storage account"
  default     = ""
}

variable "state_storage_account" {
  type        = string
  description = "storage account that holds terraform state"
  default     = ""
}

variable "state_container" {
  type        = string
  description = "blob container that holds terraform state"
  default     = "tfstate"
}

variable "prometheus_image" {
  type        = string
  description = "prometheus image pinned by digest"
  default     = "ghcr.io/jasrmg/lyra-prometheus@sha256:8f2ef61d35031c176a155d1af6d7c59d895adcf742d3db5a05b6f4ad2be715ca"

  validation {
    condition     = can(regex("^.+@sha256:[0-9a-f]{64}$", var.prometheus_image))
    error_message = "prometheus_image must be pinned by a sha256 digest"
  }
}

variable "grafana_image" {
  type        = string
  description = "grafana image pinned by digest"
  default     = "ghcr.io/jasrmg/lyra-grafana@sha256:9cb5d0c0ce4299a1d18af1691d44f33db5724c39947ff1ad4387784d8d47ab6b"

  validation {
    condition     = can(regex("^.+@sha256:[0-9a-f]{64}$", var.grafana_image))
    error_message = "grafana_image must be pinned by a sha256 digest"
  }
}

variable "grafana_admin_password" {
  type        = string
  description = "grafana admin password. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.grafana_admin_password)) >= 8 && lower(trimspace(var.grafana_admin_password)) != "admin"
    error_message = "grafana_admin_password must be at least 8 characters and must not be admin"
  }
}
