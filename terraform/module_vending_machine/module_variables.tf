# General
variable "landing_zone_type" {
  description = "Landing zone type determine if access rights are added in subscription or resource group level"
  type        = string
  validation {
    condition     = var.landing_zone_type == "subscription" || var.landing_zone_type == "resource_group"
    error_message = "landing_zone_type need to be subscription or resource_group"
  }
}
variable "tags" {
  description = "Tags added to all resources"
  type        = map(any)
  default     = {}
}
variable "location" {
  description = "Azure resource location"
  type        = string
  default     = "west europe"
}

variable "spn_graph_api_application_permissions" {
  description = "List including zero or more Graph api application permissions to add for the IAC service principal"
  type        = list(string)
  default     = []
}

variable "secret_rotation_time" {
  description = "how many days until terraform requires SPN secret rotation"
  type        = number
  default     = 26
}

# Resource naming
variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}

# Groups
variable "reader_groups" {
  description = "List including zero or more reader groups"
  type        = list(any)
  default     = []
}
variable "developer_groups" {
  description = "List including zero or more developer groups"
  type        = list(any)
  default     = []
}

variable "spn_owners" {
  description = "List including zero or more spn owners"
  type        = list(any)
  default     = []
}

variable "budget" {
  description = "Configuration object for budget"
  type = object({
    ## This feature_enabled is an module internal switch that controls if bufget is created
    feature_enabled = optional(bool, true)
    budget_amount   = optional(number, 200)
    time_grain      = optional(string, "Monthly")
    first_budget_notification = optional(object({
      threshold      = optional(number, 100)
      operator       = optional(string, "GreaterThanOrEqualTo")
      threshold_type = optional(string, "Forecasted")
      emails         = optional(list(string), [])
      contact_groups = optional(list(string), [])
      contact_roles  = optional(list(string), [])
    }))
    second_budget_notification = optional(object({
      threshold      = optional(number, 150)
      operator       = optional(string, "GreaterThanOrEqualTo")
      threshold_type = optional(string, "Forecasted")
      emails         = optional(list(string), [])
      contact_groups = optional(list(string), [])
      contact_roles  = optional(list(string), [])
    }))
  })
  default = {
    feature_enabled = false
  }
}

variable "network" {
  description = "Configuration object for networking"
  type = object({
    ## This feature_enabled is an module internal switch that controls if networking is created
    feature_enabled                = optional(bool, true)
    address_space                  = optional(list(string), null)
    firewall_ip                    = optional(string, null)
    gateway_exists                 = optional(bool, false)
    dns_servers                    = optional(list(string), null)
    hub_vwan_id                    = optional(string, null)
    vwan_internet_security_eanbled = optional(bool, true)
    ddos_plan_id                   = optional(string, null)
    create_network_watcher         = optional(bool, false)
    hub_vnet = optional(object({
      id                  = string,
      name                = string,
      resource_group_name = string
    }))
  })
  default = {
    feature_enabled = false
  }
}

variable "backend" {
  description = "Configuration object for backend"
  type = object({
    ## This feature_enabled is an module internal switch that controls if backend is created for terraform
    feature_enabled    = optional(bool, true)
    key_vault_id       = optional(string, null)
    storage_account_id = optional(string, null)
  })
  default = {
    feature_enabled = false
  }
}

variable "devops" {
  description = "Configuration devops"
  type = object({
    ## This feature_enabled is an module internal switch that controls if devops resources are created
    feature_enabled         = optional(bool, true)
    project_id              = optional(string, null)
    service_connection_name = optional(string, null)
  })
  default = {
    feature_enabled = false
  }
}

variable "additional_cicd_spn" {
  description = "list of additional cicd spn accounts"
  type = list(object({
    ## This feature_enabled is an module internal switch that controls if devops resources are created
    feature_enabled                   = optional(bool, true)
    name                              = optional(string, null)
    graph_api_application_permissions = optional(list(string), null)
  }))
  default = []
}
