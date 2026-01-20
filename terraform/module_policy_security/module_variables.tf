variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}

variable "management_group_name" {
  description = "target management group name that determines the target of the policy"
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

variable "allowed_locations" {
  type        = list(string)
  description = "List of allowed regions"
  default = [
    "West Europe",
    "North Europe",
  ]
}

variable "protected_environment_tag" {
  description = "Environment tag value to protect from deletion"
  type        = string
  default     = ""
}

variable "key_vault_certificate_maximumPercentageLife" {
  type        = number
  description = "Enter the percentage of lifetime of the certificate when you want to trigger the policy action. For example, to trigger a policy action at 80% of the certificate's valid life, enter '80'."
  default     = 80
}

variable "key_vault_certificate_minimumDaysBeforeExpiry" {
  type        = number
  description = "Enter the days before expiration of the certificate when you want to trigger the policy action. For example, to trigger a policy action 90 days before the certificate's expiration, enter '90'."
  default     = 90
}

variable "key_vault_key_maximumValidityInDays" {
  type        = number
  description = "Specify the maximum number of days a key can be valid for. Keys should be ephemeral. Using a key with a long validity period is not recommended."
  default     = 365
}

variable "key_vault_key_minimumDaysBeforeExpiration" {
  type        = number
  description = "Specify the minimum number of days that a key should remain usable prior to expiration."
  default     = 90
}

variable "key_vault_secret_minimumDaysBeforeExpiration" {
  type        = number
  description = "Specify the minimum number of days that a secret should remain usable prior to expiration."
  default     = 90
}

variable "allowed_storage_account_sku" {
  type        = list(string)
  description = "List of allowed storage account sku"
  default = [
    "Standard_GRS",
    "Standard_RAGRS",
    "Standard_GZRS",
    "Standard_RAGZRS"
  ]
}

variable "allowed_virtual_machine_sku" {
  type        = list(string)
  description = "List of allowed virtual machine sku"
  default     = []
}

variable "enabled_policies" {
  description = "list of enabled policies"
  type = object({
    audit_that_intergent_traffic_go_to_firewall               = optional(bool, false)
    audit_container_instanse_is_deployd_to_virtual_network    = optional(bool, false)
    enable_security_center_auto_provisioning_to_log_analytics = optional(bool, false)
    allowed_locations                                         = optional(bool, false)
    allowed_locations_rg                                      = optional(bool, false)
    audit_key_vault_soft_delete                               = optional(bool, false)
    deny_storage_account_sku                                  = optional(bool, false)
    deny_virtual_machines_sku                                 = optional(bool, false)
    audit_storage_account_geo_redundancy                      = optional(bool, false)
    enable_sql_database_data_encryption                       = optional(bool, false)
    audit_key_vault_deletion_protection                       = optional(bool, false)
    enable_sql_server_advanced_data_security                  = optional(bool, false)
    audit_blocked_account_read_write_removed_from_resources   = optional(bool, false)
    audit_blocked_account_owner_removed_from_resources        = optional(bool, false)
    audit_key_vault_certificate_lifetime_action_trigger       = optional(bool, false)
    audit_key_vault_certificate_validity_period               = optional(bool, false)
    audit_key_vault_secret_lifetime_action_trigger            = optional(bool, false)
    audit_key_vault_keys_max_validity_period                  = optional(bool, false)
    audit_key_vault_keys_validity                             = optional(bool, false)
    audit_key_vault_secret_validity                           = optional(bool, false)
    audit_virtual_machines_backup_enabled                     = optional(bool, false)
    audit_storage_account_soft_delete                         = optional(bool, false)
    enable_key_vault_purge_protection                         = optional(bool, false)
    enable_key_vault_soft_delete                              = optional(bool, false)
    enable_storage_account_soft_delete                        = optional(bool, false)
    protect_from_deletion                                     = optional(bool, false)
  })
}
