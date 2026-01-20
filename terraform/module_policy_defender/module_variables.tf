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

variable "services" {
  description = "Object with one or more, service name = pricing tier for it"
  type = object({
    VirtualMachines               = optional(string, "Disabled"),
    SqlServers                    = optional(string, "Disabled"),
    SqlserverVirtualMachines      = optional(string, "Disabled"),
    OpenSourceRelationalDatabases = optional(string, "Disabled"),
    AppServices                   = optional(string, "Disabled"),
    StorageAccounts               = optional(string, "Disabled"),
    KeyVaults                     = optional(string, "Disabled"),
    Arm                           = optional(string, "Disabled"),
    Containers                    = optional(string, "Disabled"),
    CloudPosture                  = optional(string, "Disabled"),
  })
  validation {
    condition = alltrue([
      var.services.VirtualMachines == "Standard" || var.services.VirtualMachines == "Free" || var.services.VirtualMachines == "Disabled",
      var.services.SqlServers == "Standard" || var.services.SqlServers == "Free" || var.services.SqlServers == "Disabled",
      var.services.SqlserverVirtualMachines == "Standard" || var.services.SqlserverVirtualMachines == "Free" || var.services.SqlserverVirtualMachines == "Disabled",
      var.services.OpenSourceRelationalDatabases == "Standard" || var.services.OpenSourceRelationalDatabases == "Free" || var.services.OpenSourceRelationalDatabases == "Disabled",
      var.services.AppServices == "Standard" || var.services.AppServices == "Free" || var.services.AppServices == "Disabled",
      var.services.StorageAccounts == "Standard" || var.services.StorageAccounts == "Free" || var.services.StorageAccounts == "Disabled",
      var.services.KeyVaults == "Standard" || var.services.KeyVaults == "Free" || var.services.KeyVaults == "Disabled",
      var.services.Arm == "Standard" || var.services.Arm == "Free" || var.services.Arm == "Disabled",
      var.services.Containers == "Standard" || var.services.Containers == "Free" || var.services.Containers == "Disabled",
      var.services.CloudPosture == "Standard" || var.services.CloudPosture == "Free" || var.services.CloudPosture == "Disabled",
    ])
    error_message = "Value must be Standard, Free or Disabled string"
  }
}

variable "resourceGroupName" {
  description = "Resource group name for log analytics"
  type        = string
}

variable "workspaceResourceId" {
  description = "Resource ID for log analytics workspace"
  type        = string
}

variable "security_contact" {
  description = "Security contact for subscriptions"
  type = object({
    email               = string,
    notifications_level = optional(string, "")
    notifications_role  = optional(string, "")
  })
}

variable "enabled_cspm_configuration" {
  description = "configure Cloud Posture"
  type = object({
    sensitive_data_discovery                       = optional(string, "false")
    container_registries_vulnerability_assessments = optional(string, "false")
    agentless_discovery_for_kubernetes             = optional(string, "false")
    agentless_vm_scanning                          = optional(string, "false")
    entra_permissions_management                   = optional(string, "false")
  })
  default = {
    sensitive_data_discovery                       = "false"
    container_registries_vulnerability_assessments = "false"
    agentless_discovery_for_kubernetes             = "false"
    agentless_vm_scanning                          = "false"
    entra_permissions_management                   = "false"
  }
  validation {
    condition = alltrue([
      var.enabled_cspm_configuration.sensitive_data_discovery == "true" || var.enabled_cspm_configuration.sensitive_data_discovery == "false",
      var.enabled_cspm_configuration.container_registries_vulnerability_assessments == "true" || var.enabled_cspm_configuration.container_registries_vulnerability_assessments == "false",
      var.enabled_cspm_configuration.agentless_discovery_for_kubernetes == "true" || var.enabled_cspm_configuration.agentless_discovery_for_kubernetes == "false",
      var.enabled_cspm_configuration.agentless_vm_scanning == "true" || var.enabled_cspm_configuration.agentless_vm_scanning == "false",
      var.enabled_cspm_configuration.entra_permissions_management == "true" || var.enabled_cspm_configuration.entra_permissions_management == "false",
    ])
    error_message = "Value must be true or false string"
  }
}

variable "enabled_server_plan_configuration" {
  description = "configure defender server plan"
  type = object({
    subPlan                            = optional(string, "Disabled")
    isAgentlessVmScanningEnabled       = optional(string, "true")
    isMdeDesignatedSubscriptionEnabled = optional(string, "true")
  })
  default = {
    subPlan = "Disabled"
  }
  validation {
    condition = alltrue([
      var.enabled_server_plan_configuration.subPlan == "Disabled" || var.enabled_server_plan_configuration.subPlan == "P1" || var.enabled_server_plan_configuration.subPlan == "P2",
      var.enabled_server_plan_configuration.isAgentlessVmScanningEnabled == "true" || var.enabled_server_plan_configuration.isAgentlessVmScanningEnabled == "false",
      var.enabled_server_plan_configuration.isMdeDesignatedSubscriptionEnabled == "true" || var.enabled_server_plan_configuration.isMdeDesignatedSubscriptionEnabled == "false",
    ])
    error_message = "subPlan value must be P1 or P2. Other variables must be true or false string"
  }
}

variable "enabled_key_vault_plan_configuration" {
  description = "configure defender Key Vault plan"
  type = object({
    subPlan = optional(string, "Disabled")
  })
  default = {
    subPlan = "Disabled"
  }
  validation {
    condition = alltrue([
      var.enabled_key_vault_plan_configuration.subPlan == "PerTransaction" || var.enabled_key_vault_plan_configuration.subPlan == "PerKeyVault",
    ])
    error_message = "subPlan value must be PerTransaction or PerKeyVault"
  }
}

variable "enabled_resource_manager_plan_configuration" {
  description = "configure defender Resource Manager plan"
  type = object({
    subPlan = optional(string, "Disabled")
  })
  default = {
    subPlan = "Disabled"
  }
  validation {
    condition = alltrue([
      var.enabled_resource_manager_plan_configuration.subPlan == "PerSubscription" || var.enabled_resource_manager_plan_configuration.subPlan == "PerApiCall",
    ])
    error_message = "subPlan value must be PerSubscription or PerKeyVault"
  }
}
