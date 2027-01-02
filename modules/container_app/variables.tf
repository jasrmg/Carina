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

variable "name_suffix" {
  type        = string
  description = "optional suffix for a preview app. empty keeps the name app-<workload>-<environment>"
  default     = ""

  validation {
    condition     = var.name_suffix == "" || can(regex("^[a-z0-9]([a-z0-9-]{0,12}[a-z0-9])?$", var.name_suffix))
    error_message = "name_suffix must be empty or 1 to 14 lowercase letters, digits, or hyphens"
  }

  validation {
    condition     = length(var.name_suffix == "" ? "app-${var.workload}-${var.environment}" : "app-${var.workload}-${var.environment}-${var.name_suffix}") <= 32
    error_message = "container app name must be 32 characters or fewer"
  }
}

variable "min_replicas" {
  type        = number
  description = "minimum replica count. 0 lets a preview scale to zero"
  default     = 1

  validation {
    condition     = var.min_replicas >= 0 && var.min_replicas <= 10
    error_message = "min_replicas must be between 0 and 10"
  }
}

variable "max_replicas" {
  type        = number
  description = "maximum replica count"
  default     = 1

  validation {
    condition     = var.max_replicas >= 1 && var.max_replicas <= 10
    error_message = "max_replicas must be between 1 and 10"
  }

  validation {
    condition     = var.max_replicas >= var.min_replicas
    error_message = "max_replicas must be greater than or equal to min_replicas"
  }
}

variable "http_concurrent_requests" {
  type        = number
  description = "concurrent requests per replica before the http scale rule adds a replica"
  default     = 10

  validation {
    condition     = var.http_concurrent_requests >= 1 && var.http_concurrent_requests <= 1000
    error_message = "http_concurrent_requests must be between 1 and 1000"
  }
}

variable "target_port" {
  type        = number
  description = "port the container listens on. flowtify and grafana use 3000. prometheus uses 9090"
  default     = 3000

  validation {
    condition     = var.target_port >= 1 && var.target_port <= 65535 && floor(var.target_port) == var.target_port
    error_message = "target_port must be a whole number between 1 and 65535"
  }
}

variable "external_enabled" {
  type        = bool
  description = "true publishes the app outside the environment. false keeps it reachable only from apps in the same environment"
  default     = true
}

variable "system_assigned_identity" {
  type        = bool
  description = "true gives the app its own azure identity"
  default     = false
}
