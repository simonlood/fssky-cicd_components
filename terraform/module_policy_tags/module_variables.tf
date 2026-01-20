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

variable "general_tag" {
  description = "Tags to add for general resource groups"
  type        = any
  default     = {}
}

variable "excluded_rgs" {
  description = "Resource Groups that are not blobked by not having tags"
  type        = list(string)
  default     = ["NetworkWatcherRG"]
}

variable "location" {
  description = "Policy assignment location"
  type        = string
  default     = "west europe"
}
