# input variables for the postgresql module

variable "workload" {
  type        = string
  description = "short name of the workload that owns the postgresql server"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,15}$", var.workload))
    error_message = "workload must be 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "environment" {
  type        = string
  description = "environment the postgresql server belongs to"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "location" {
  type        = string
  description = "azure region for the postgresql server"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "resource_group_name" {
  type        = string
  description = "name of the rg that holds the postgresql server"

  validation {
    condition     = can(regex("^rg-[a-z][a-z0-9]{1,15}-(dev|prod)$", var.resource_group_name))
    error_message = "resource_group_name must be rg-<workload>-<environment>"
  }
}

variable "administrator_password" {
  type        = string
  description = "administrator password for the postgresql server. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition = (
      length(var.administrator_password) >= 8 &&
      can(regex("[A-Z]", var.administrator_password)) &&
      can(regex("[a-z]", var.administrator_password)) &&
      can(regex("[0-9]", var.administrator_password))
    )
    error_message = "administrator_password must be at least 8 characters and include upper case, lower case, and a digit"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the postgresql server. becomes the owner tag"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the postgresql server is charged to. becomes the cost_center tag"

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
