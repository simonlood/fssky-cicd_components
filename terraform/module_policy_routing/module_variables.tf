variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}

variable "management_group_id" {
  description = "target management group resource ID that determines the location of the policy definition"
  type        = string
}

variable "managed_identity_id" {
  description = "Managed identity ID for policy remediation"
  type        = list(string)
  default     = []
}

variable "location" {
  description = "Policy assignment location"
  type        = string
  default     = "west europe"
}
variable "enabled_policies" {
  description = "list of enabled policies"
  type = object({
    pe_route_forced               = optional(bool, false)
    audit_network_watcher_enabled = optional(bool, false)
    link_route_table              = optional(bool, false)
  })
}
