# input variables for the prod platform

variable "location" {
  type        = string
  description = "azure region for the platform"
  default     = "southeastasia"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}


variable "owner" {
  type        = string
  description = "person or team that owns the platform"
  default     = "jasrmg"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the platform is charged to"
  default     = "portfolio"

  validation {
    condition     = length(trimspace(var.cost_center)) > 0
    error_message = "cost_center must not be empty"
  }
}

variable "address_space" {
  type        = list(string)
  description = "address prefixes of the vnet"
}

variable "subnets" {
  type = map(object({
    address_prefixes = list(string)
    delegation = optional(object({
      name         = string
      service_name = string
      actions      = list(string)
    }))
  }))
  description = "subnet keyed by name. a subnet may carry one service delegation"
}