variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}

variable "management_group_id" {
  description = "target management group resource ID that determines the location of the policy definition"
  type        = string
}

variable "management_group_name" {
  description = "target management group resource name that determines the location of the policy remediation"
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

variable "log_analytics_id" {
  description = "subscription id of central managed private dns zones"
  type        = string
}

variable "configs" {
  description = "Configuration for all diagnostic settings"
}

variable "builtin_configs" {
  description = "Configuration for all buildin diagnostic settings"
}
