# input variables for the flowtify prod workload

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