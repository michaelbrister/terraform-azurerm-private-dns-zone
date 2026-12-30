variable "resource_group_name" {
  description = "Resource group name for the private dns zone."
  type        = string
}

variable "name" {
  description = "Name for the private dns zone."
  type        = string

  validation {
    condition     = length(split(".", var.name)) >= 2 && alltrue([for label in split(".", var.name) : can(regex("(?i)^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$", label))])
    error_message = "Use a DNS domain such as privatelink.azurecr.io."
  }
}

variable "workload" {
  description = "Workload for the private dns zone."
  type        = string
}

variable "environment" {
  description = "Environment for the private dns zone."
  type        = string
}

variable "link_name" {
  description = "Link name for the private dns zone."
  type        = string
}

variable "virtual_network_id" {
  description = "Virtual network id for the private dns zone."
  type        = string
}

variable "wildcard" {
  description = "Wildcard for the private dns zone."
  type        = object({ address = string, ttl = number })
  default     = null
}

variable "enable_default_tags" {
  description = "When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Map of resource tags to apply to the resources. Overrides default tags on matching keys."
  type        = map(string)
  default     = {}
}
