# input variables for a flowtify pull request preview

variable "location" {
  type        = string
  description = "azure region for the preview app"
  default     = "southeastasia"

  validation {
    condition     = contains(["southeastasia", "eastasia"], var.location)
    error_message = "location must be se or east asia"
  }
}

variable "owner" {
  type        = string
  description = "person or team that owns the preview app"
  default     = "jasrmg"

  validation {
    condition     = length(trimspace(var.owner)) > 0
    error_message = "owner must not be empty"
  }
}

variable "cost_center" {
  type        = string
  description = "cost center the preview app is charged to"
  default     = "portfolio"

  validation {
    condition     = length(trimspace(var.cost_center)) > 0
    error_message = "cost_center must not be empty"
  }
}

variable "pull_request_number" {
  type        = number
  description = "pull request number. becomes the app name suffix pr<n>"

  validation {
    condition     = var.pull_request_number >= 1 && floor(var.pull_request_number) == var.pull_request_number
    error_message = "pull_request_number must be a whole number of 1 or more"
  }
}

variable "resource_group_id" {
  type        = string
  description = "flowtify dev resource group id. empty reads it from flowtify dev state. tests pass a dummy id"
  default     = ""

  validation {
    condition     = var.resource_group_id == "" || can(regex("^/subscriptions/[^/]+/resourceGroups/[^/]+$", var.resource_group_id))
    error_message = "resource_group_id must be empty or a resource group id"
  }
}

variable "container_app_environment_id" {
  type        = string
  description = "flowtify dev container app environment id. empty reads it from flowtify dev state. tests pass a dummy id"
  default     = ""

  validation {
    condition     = var.container_app_environment_id == "" || can(regex("^/subscriptions/.+/resourceGroups/.+/providers/Microsoft.App/managedEnvironments/.+$", var.container_app_environment_id))
    error_message = "container_app_environment_id must be empty or a container app environment id"
  }
}

variable "state_resource_group" {
  type        = string
  description = "resource group of the terraform state storage account"
  default     = ""
}

variable "state_storage_account" {
  type        = string
  description = "storage account that holds terraform state"
  default     = ""
}

variable "state_container" {
  type        = string
  description = "blob container that holds terraform state"
  default     = "tfstate"
}

variable "image" {
  type        = string
  description = "flowtify image pinned by digest"

  validation {
    condition     = can(regex("^.+@sha256:[0-9a-f]{64}$", var.image))
    error_message = "image must be pinned by a sha256 digest"
  }
}

variable "firebase_api_key" {
  type        = string
  description = "firebase api key for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.firebase_api_key)) > 0
    error_message = "firebase_api_key must not be empty"
  }
}

variable "firebase_auth_domain" {
  type        = string
  description = "firebase auth domain for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.firebase_auth_domain)) > 0
    error_message = "firebase_auth_domain must not be empty"
  }
}

variable "firebase_project_id" {
  type        = string
  description = "firebase project id for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.firebase_project_id)) > 0
    error_message = "firebase_project_id must not be empty"
  }
}

variable "firebase_storage_bucket" {
  type        = string
  description = "firebase storage bucket for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.firebase_storage_bucket)) > 0
    error_message = "firebase_storage_bucket must not be empty"
  }
}

variable "firebase_messaging_sender_id" {
  type        = string
  description = "firebase messaging sender id for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.firebase_messaging_sender_id)) > 0
    error_message = "firebase_messaging_sender_id must not be empty"
  }
}

variable "firebase_app_id" {
  type        = string
  description = "firebase app id for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.firebase_app_id)) > 0
    error_message = "firebase_app_id must not be empty"
  }
}

variable "cloudinary_upload_preset" {
  type        = string
  description = "cloudinary unsigned upload preset for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.cloudinary_upload_preset)) > 0
    error_message = "cloudinary_upload_preset must not be empty"
  }
}

variable "cloudinary_cloud_name" {
  type        = string
  description = "cloudinary cloud name for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.cloudinary_cloud_name)) > 0
    error_message = "cloudinary_cloud_name must not be empty"
  }
}

variable "openweather_api_key" {
  type        = string
  description = "openweather api key for the azure copy. pass it from the environment, never from a committed file"
  sensitive   = true

  validation {
    condition     = length(trimspace(var.openweather_api_key)) > 0
    error_message = "openweather_api_key must not be empty"
  }
}