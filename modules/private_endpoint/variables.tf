# input variables for the private endpoint module

variable "workload" {
  type        = string
  description = "short name of the workload that owns the private endpoint"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,15}$", var.workload))
    error_message = "workload must be 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "environment" {
  type        = string
  description = "environment the private endpoint belongs to"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "location" {
  type        = string
  description = "azure region for the private endpoint"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "resource_group_id" {
  type        = string
  description = "resource id of the rg that holds the private endpoint"

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a resource group id"
  }
}

variable "subnet_id" {
  type        = string
  description = "subnet id the private endpoint lands in"

  validation {
    condition     = can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.Network/virtualNetworks/.+/subnets/.+$", var.subnet_id))
    error_message = "subnet_id must be a subnet resource id"
  }
}

variable "target_resource_id" {
  type        = string
  description = "resource id of the service the private endpoint connects to"
}

variable "subresource_names" {
  type        = list(string)
  description = "private link subresource names, such as blob"
  default     = ["blob"]
}

variable "role" {
  type        = string
  description = "optional suffix when a workload needs more than one private endpoint"
  default     = ""

  validation {
    condition     = var.role == "" || can(regex("^[a-z][a-z0-9]{1,15}$", var.role))
    error_message = "role must be empty, or 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the private endpoint. becomes the owner tag"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the private endpoint is charged to. becomes the cost_center tag"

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