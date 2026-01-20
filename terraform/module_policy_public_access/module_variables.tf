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

variable "public_access_audit_deny" {
  description = "Resources with: name, resource and effect values"
  type        = any
}

variable "nic_pip_effect" {
  description = "Network Interface Public ip"
  type        = string
  default     = "Allow"
  validation {
    condition     = var.nic_pip_effect == "Allow" || var.nic_pip_effect == "Deny"
    error_message = "nic_pip_effect need to be Allow or Deny"
  }
}

variable "managed_disk_effect" {
  description = "Managed Disk effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.managed_disk_effect == "Audit" || var.managed_disk_effect == "Disabled"
    error_message = "managed_disk_effect need to be Audit or Disabled"
  }
}

variable "storage_account_effect" {
  description = "Key vault effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.storage_account_effect == "Audit" || var.storage_account_effect == "Deny" || var.storage_account_effect == "Disabled"
    error_message = "storage_account_effect need to be Disabled, Audit or Deny"
  }
}

variable "aks_effect" {
  description = "Aks effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.aks_effect == "Audit" || var.aks_effect == "Deny" || var.aks_effect == "Disabled"
    error_message = "aks_effect need to be Disabled, Audit or Deny"
  }
}

variable "function_app_slot_effect" {
  description = "Function App slot effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.function_app_slot_effect == "Audit" || var.function_app_slot_effect == "Deny" || var.function_app_slot_effect == "Disabled"
    error_message = "function_app_slot_effect need to be Disabled, Audit or Deny"
  }
}
variable "event_hub_effect" {
  description = "Event hub effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.event_hub_effect == "Audit" || var.event_hub_effect == "Deny" || var.event_hub_effect == "Disabled"
    error_message = "event_hub_effect need to be Disabled, Audit or Deny"
  }
}
variable "event_grid_topic_effect" {
  description = "Event grid topic effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.event_grid_topic_effect == "Audit" || var.event_grid_topic_effect == "Deny" || var.event_grid_topic_effect == "Disabled"
    error_message = "event_grid_topic_effect need to be Disabled, Audit or Deny"
  }
}
variable "key_vault_hsm_effect" {
  description = "Key Vault HSM effect"
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.key_vault_hsm_effect == "Audit" || var.key_vault_hsm_effect == "Deny" || var.key_vault_hsm_effect == "Disabled"
    error_message = "key_vault_hsm_effect need to be Disabled, Audit or Deny"
  }
}

variable "file_sync_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.file_sync_effect == "Audit" || var.file_sync_effect == "Deny" || var.file_sync_effect == "Disabled"
    error_message = "file_sync_effect need to be Disabled, Audit or Deny"
  }
}
variable "signalir_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.signalir_effect == "Audit" || var.signalir_effect == "Deny" || var.signalir_effect == "Disabled"
    error_message = "signalir_effect need to be Disabled, Audit or Deny"
  }
}
variable "app_service_environment_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.app_service_environment_effect == "Audit" || var.app_service_environment_effect == "Deny" || var.app_service_environment_effect == "Disabled"
    error_message = "app_service_environment_effect need to be Disabled, Audit or Deny"
  }
}
variable "key_vault_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.key_vault_effect == "Audit" || var.key_vault_effect == "Deny" || var.key_vault_effect == "Disabled"
    error_message = "key_vault_effect need to be Disabled, Audit or Deny"
  }
}
variable "machine_learning_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.machine_learning_effect == "Audit" || var.machine_learning_effect == "Deny" || var.machine_learning_effect == "Disabled"
    error_message = "machine_learning_effect need to be Disabled, Audit or Deny"
  }
}
variable "databricks_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.databricks_effect == "Audit" || var.databricks_effect == "Deny" || var.databricks_effect == "Disabled"
    error_message = "databricks_effect need to be Disabled, Audit or Deny"
  }
}
variable "postgre_sql_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.postgre_sql_effect == "Audit" || var.postgre_sql_effect == "Deny" || var.postgre_sql_effect == "Disabled"
    error_message = "postgre_sql_effect need to be Disabled, Audit or Deny"
  }
}
variable "log_analytics_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.log_analytics_effect == "Audit" || var.log_analytics_effect == "Deny" || var.log_analytics_effect == "Disabled"
    error_message = "log_analytics_effect need to be Disabled, Audit or Deny"
  }
}
variable "application_insights_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.application_insights_effect == "Audit" || var.application_insights_effect == "Deny" || var.application_insights_effect == "Disabled"
    error_message = "application_insights_effect need to be Disabled, Audit or Deny"
  }
}
variable "app_slot_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.app_slot_effect == "Audit" || var.app_slot_effect == "Deny" || var.app_slot_effect == "Disabled"
    error_message = "app_slot_effect need to be Disabled, Audit or Deny"
  }
}
variable "automation_account_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.automation_account_effect == "Audit" || var.automation_account_effect == "Deny" || var.automation_account_effect == "Disabled"
    error_message = "automation_account_effect need to be Disabled, Audit or Deny"
  }
}
variable "function_app_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.function_app_effect == "Audit" || var.function_app_effect == "Deny" || var.function_app_effect == "Disabled"
    error_message = "function_app_effect need to be Disabled, Audit or Deny"
  }
}
variable "web_app_service_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.web_app_service_effect == "Audit" || var.web_app_service_effect == "Deny" || var.web_app_service_effect == "Disabled"
    error_message = "web_app_service_effect need to be Disabled, Audit or Deny"
  }
}
variable "logic_app_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.logic_app_effect == "Audit" || var.logic_app_effect == "Deny" || var.logic_app_effect == "Disabled"
    error_message = "logic_app_effect need to be Disabled, Audit or Deny"
  }
}
variable "sql_managed_instance_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.sql_managed_instance_effect == "Audit" || var.sql_managed_instance_effect == "Deny" || var.sql_managed_instance_effect == "Disabled"
    error_message = "sql_managed_instance_effect need to be Disabled, Audit or Deny"
  }
}
variable "virtual_desktop_hostpools_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.virtual_desktop_hostpools_effect == "Audit" || var.virtual_desktop_hostpools_effect == "Deny" || var.virtual_desktop_hostpools_effect == "Disabled"
    error_message = "virtual_desktop_hostpools_effect need to be Disabled, Audit or Deny"
  }
}
variable "mysql_flexible_server_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.mysql_flexible_server_effect == "Audit" || var.mysql_flexible_server_effect == "Deny" || var.mysql_flexible_server_effect == "Disabled"
    error_message = "mysql_flexible_server_effect need to be Disabled, Audit or Deny"
  }
}
variable "service_bus_namespace_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.service_bus_namespace_effect == "Audit" || var.service_bus_namespace_effect == "Deny" || var.service_bus_namespace_effect == "Disabled"
    error_message = "service_bus_namespace_effect need to be Disabled, Audit or Deny"
  }
}
variable "container_apps_environment_effect" {
  type        = string
  default     = "Disabled"
  validation {
    condition     = var.container_apps_environment_effect == "Audit" || var.container_apps_environment_effect == "Deny" || var.container_apps_environment_effect == "Disabled"
    error_message = "container_apps_environment_effect need to be Disabled, Audit or Deny"
  }
}
