variable "resource_location" {
  description = "Location / Region where Dataplatform resources will be deployed"
  type        = string
  default     = "westeurope"
}
variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}
variable "action_groups" {
  description = "List of Action Group:s"
  type = list(object({
    name = string
    id   = string
  }))
}
locals {
  action_group_ids = [for ag in var.action_groups : ag.id] # make new list with only ID:S
}

variable "log_analytics_workspace_id" {
  type        = string
  description = "Log Analytics Workspace ID"
}
# Optional alert selections
variable "enabled_log_analytics_monitorings" {
  description = "list of enabled monitorings in log analytics workspace"
  type = object({
    data_factory_failed_pipeline  = optional(bool, false)
    data_factory_queued_pipeline  = optional(bool, false)
    data_factory_timeout_pipeline = optional(bool, false)
    sqldb_highcpu                 = optional(bool, false)
    sqldb_highmem                 = optional(bool, false)
    sqldb_highdtu                 = optional(bool, false)
    sqldb_highdwu                 = optional(bool, false)
    function_app                  = optional(bool, false)
    Logic_app                     = optional(bool, false)
    powerbi                       = optional(bool, false)
    storage_account_sas_usage     = optional(bool, false)
    key_vault_usege               = optional(bool, false)
    databricks_new_user           = optional(bool, false)
  })
}
variable "sql_database_ids" {
  description = "List of sql database ID:s"
  type        = list(string)
  default     = []
}

variable "sql_dwu_database_ids" {
  description = "List of sql dwu database ID:s"
  type        = list(string)
  default     = []
}

variable "sql_dtu_database_ids" {
  description = "List of sql dtu database ID:s"
  type        = list(string)
  default     = []
}

variable "function_app_ids" {
  description = "List of sql dtu database ID:s"
  type        = list(string)
  default     = []
}
variable "virtual_machine_ids" {
  description = "List of Virtual Machine ID:s"
  type        = list(string)
  default     = []
}

variable "excluded_pipelines" {
  description = "List of pipelines to exclude from data factory metric module alerts"
  type        = string
  default     = "''"  
}

variable "budget" {
  description = "Configuration object for budget"
  type = object({
    ## This feature_enabled is an module internal switch that controls if bufget is created
    feature_enabled    = optional(bool, true)
    target_resource_id = optional(string, "")
    budget_amount      = optional(number, 200)
    time_grain         = optional(string, "Monthly")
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
