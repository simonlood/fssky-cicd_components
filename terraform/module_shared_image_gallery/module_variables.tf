variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type = map
}
variable "resource_group_name" {
  description = "Name of the resource group where agent image and scale set will be deployed"
}
variable "resource_group_location" {
  description = "Location of the resource group where agent image and scale set will be deployed"
}
variable "common_tags" {
  description = "Tags to be added to all modules resources"
  type        = map(string)
  default     = {}
}
