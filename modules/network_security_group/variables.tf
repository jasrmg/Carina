# input variables for the network security group module

variable "workload" {
  type        = string
  description = "short name of the workload that owns the network security group"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,15}$", var.workload))
    error_message = "workload must be 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "environment" {
  type        = string
  description = "environment the network security group belongs to"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "role" {
  type        = string
  description = "subnet role this network security group protects"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}$", var.role))
    error_message = "role must be 2 to 31 lowercase letters, digits, or hyphens and start with a letter"
  }
}

variable "location" {
  type        = string
  description = "azure region for the network security group"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "resource_group_id" {
  type        = string
  description = "resource id of the rg that holds the network security group"

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a resource group id"
  }
}

variable "security_rules" {
  type = map(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = optional(string)
    destination_port_range     = optional(string)
    destination_port_ranges    = optional(set(string))
    source_address_prefix      = optional(string)
    destination_address_prefix = optional(string)
    description                = optional(string)
  }))
  description = "security rules keyed by a stable name"
  default     = {}

  validation {
    condition = alltrue([
      for rule in values(var.security_rules) :
      contains(["Inbound", "Outbound"], rule.direction) &&
      contains(["Allow", "Deny"], rule.access) &&
      rule.priority >= 100 &&
      rule.priority <= 4096
    ])
    error_message = "every rule needs direction inbound or outbound, access allow or deny, and a priority from 100 to 4096"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the network security group. becomes the owner tag"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the network security group is charged to. becomes the cost_center tag"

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