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

variable "private_dns_zone_subscription_id" {
  description = "subscription id of central managed private dns zones"
  type        = string
}

variable "private_dns_zone_resource_group_name" {
  description = "resource group name of central managed private dns zones"
  type        = string
}

variable "private_dns_zones" {
  description = "private dns zones including: subresource, resource id type part and private dns zone name values"
  type        = any
}
