# input variables for the function app module

variable "workload" {
  type        = string
  description = "short name of the workload that owns the function app"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,15}$", var.workload))
    error_message = "workload must be 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "environment" {
  type        = string
  description = "environment the function app belongs to"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "location" {
  type        = string
  description = "azure region for the function app"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "resource_group_id" {
  type        = string
  description = "resource id of the rg that holds the function app"

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a resource group id"
  }
}

variable "service_plan_id" {
  type        = string
  description = "resource id of the app service plan"

  validation {
    condition     = can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.Web/serverfarms/.+$", var.service_plan_id))
    error_message = "service_plan_id must be an app service plan id"
  }
}

variable "storage_account_name" {
  type        = string
  description = "name of the storage account the function app uses"

  validation {
    condition     = can(regex("^st[a-z][a-z0-9]{1,15}(dev|prod)$", var.storage_account_name))
    error_message = "storage_account_name must be st<workload><environment>"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the function app. becomes the owner tag"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the function app is charged to. becomes the cost_center tag"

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