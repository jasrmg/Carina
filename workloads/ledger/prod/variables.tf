# input variables for the ledger prod workload

variable "location" {
  type        = string
  description = "azure region for the workload"
  default     = "southeastasia"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the workload"
  default     = "jasrmg"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the workload is charged to"
  default     = "portfolio"

  validation {
    condition     = length(trimspace(var.cost_center)) > 0
    error_message = "cost_center must not be empty"
  }
}

variable "subnet_id" {
  type        = string
  description = "private-endpoints subnet id from the platform outputs"

  validation {
    condition     = can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.Network/virtualNetworks/.+/subnets/.+$", var.subnet_id))
    error_message = "subnet_id must be a subnet resource id"
  }
}

variable "administrator_password" {
  type        = string
  description = "administrator password for postgresql. pass it from the environment, never from a committed file"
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
