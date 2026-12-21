# input variables for the network module

variable "workload" {
  type        = string
  description = "short name of the workload that owns the network"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{1,15}$", var.workload))
    error_message = "workload must be 2 to 16 lowercase letters or digits and start with a letter"
  }
}

variable "environment" {
  type        = string
  description = "environment the network belongs to"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "location" {
  type        = string
  description = "azure region for the network"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "resource_group_id" {
  type        = string
  description = "resource id of the rg that holds the network"

  validation {
    condition     = can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be a resource group id"
  }
}

variable "address_space" {
  type        = list(string)
  description = "address prefixes of the virtual network"

  validation {
    condition     = length(var.address_space) > 0 && alltrue([for cidr in var.address_space : can(cidrhost(cidr, 0))])
    error_message = "address_space must be one or more cidr prefixes"
  }
}

variable "subnets" {
  type = map(object({
    address_prefixes = list(string)
    delegation = optional(object({
      name         = string
      service_name = string
      actions      = list(string)
    }))
    network_security_group_id         = optional(string)
    private_endpoint_network_policies = optional(string, "Enabled")
  }))

  description = "subnets keyed by name. a subnet may carry one service delegation and one network security group"

  validation {
    condition     = length(var.subnets) > 0
    error_message = "subnets must not be empty"
  }

  validation {
    condition = alltrue(flatten([
      for subnet in values(var.subnets) : [
        for cidr in subnet.address_prefixes : can(cidrhost(cidr, 0))
      ]
    ]))
    error_message = "every subnet prefix must be a cidr"
  }

  validation {
    condition = alltrue([
      for subnet in values(var.subnets) :
      subnet.network_security_group_id == null || can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.Network/networkSecurityGroups/.+$", subnet.network_security_group_id))
    ])
    error_message = "network_security_group_id must be a network security group id"
  }

  validation {
    condition = alltrue([
      for subnet in values(var.subnets) :
      contains(["Disabled", "Enabled", "NetworkSecurityGroupEnabled", "RouteTableEnabled"], subnet.private_endpoint_network_policies)
    ])
    error_message = "private_endpoint_network_policies must be Disabled, Enabled, NetworkSecurityGroupEnabled, or RouteTableEnabled"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the network. becomes the owner tag"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the network is charged to. becomes the cost_center tag"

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
