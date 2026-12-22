# input variables for the container app module

variable "workload" {
  type        = string
  description = "short name of the workload that owns the container app"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,15}$", var.workload))
    error_message = "workload must be 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "environment" {
  type        = string
  description = "environment the container app belongs to"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "location" {
  type        = string
  description = "azure region for the container app"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "resource_group_id" {
  type        = string
  description = "resource id of the rg that holds the container app"

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a resource group id"
  }
}

variable "container_app_environment_id" {
  type        = string
  description = "resource id of the container app environment that runs this app"

  validation {
    condition     = can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.App/managedEnvironments/.+$", var.container_app_environment_id))
    error_message = "container_app_environment_id must be a container app environment id"
  }
}

variable "image" {
  type        = string
  description = "container image pinned by digest, such as ghcr.io/jasrmg/flowtify@sha256:..."

  validation {
    condition     = can(regex("^.+@sha256:[0-9a-f]{64}$", var.image))
    error_message = "image must be pinned by a sha256 digest"
  }
}

variable "environment_variables" {
  type        = map(string)
  description = "environment variables passed to the container. pass secrets from the environment, never from a committed file"
  sensitive   = true
  default     = {}
}

variable "owner" {
  type        = string
  description = "person or team that owns the container app. becomes the owner tag"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the container app is charged to. becomes the cost_center tag"

  validation {
    condition     = length(trimspace(var.cost_center)) > 0
    error_message = "cost_center must not be empty"
  }
}

variable "tags" {
  type        = map(string)
  description = "extra tags to add. the standard tags win if a key is repeated"
  default     = {}
}