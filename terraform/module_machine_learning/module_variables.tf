variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}
variable "resource_location" {
  description = "Location / Region where Machine Learning resources will be deployed"
  type        = string
  default     = "westeurope"
}
variable "common_tags" {
  description = "Tags to be added to all modules resources"
  type        = map(string)
  default     = {}
}
variable "environment_type" {
  description = "Environment type f.ex dev, test, prod"
  type        = string
}

variable "landing_zone_network" {
  description = <<des
Collection of virtual network and subnet-data objects that are used for Machine Learning networking.

firewall_bypass_ips: List of IPv4 addresses that will be added as resource firawall exceptions f.ex firewall_bypass_ips = ["13.80.140.94"]
This automatically enables default rule "Deny"
des

  type = object({
    feature_enabled                 = optional(bool, true)
    virtual_network                 = optional(object({ id = string, name = string, resource_group_name = string, address_space = list(string), location = string }))
    machine_learning_private_subnet = optional(object({ id = string, name = string }))
    firewall_bypass_ips             = optional(list(string), []) ## Defaults to Empty list, because otherways previously assigned IPs wouldn't be removed.
  })
  default = {
    feature_enabled = false
  }
  validation {
    ## If landing_zone_network is given, it must include all properties.
    condition = var.landing_zone_network.feature_enabled ? alltrue([
      var.landing_zone_network.virtual_network != null,
      var.landing_zone_network.machine_learning_private_subnet != null,
    ]) : true
    error_message = "if landing_zone_network is given, all properties (virtual_network,machine_learning_private_subnet) need to have valid values "
  }
}

## Permissions
variable "group_role_assignments" {
  description = "Optional data objects for AAD groups used to grant owner, developer and reader access to environments"
  type = object({
    machine_learning_owner_aad_group     = optional(object({ id = string, object_id = string }))
    machine_learning_developer_aad_group = optional(object({ id = string, object_id = string }))
    machine_learning_reader_aad_group    = optional(object({ id = string, object_id = string }))
  })
  default = {}
}

## Security decision
variable "allow_public_endpoint" {
  description = "Determines if environment is secured with network settings on the resources"
  type        = bool
  default     = true
}
