variable "naming_prefix" {
  description = "prefix for resource names"
  type        = string
}

variable "naming_suffix" {
  description = "suffix for resource names"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  type        = string
  default     = "westeurope"
  description = "The Azure region where to put the app into. See regions here: https://azure.microsoft.com/en-us/global-infrastructure/locations/ and abbreviations here: https://www.jlaundry.nz/2022/azure_region_abbreviations/"
}

variable "workspace_id" {
  description = "Log analytics workspace id for Application Insights"
  type        = string
}

variable "key_vault_id" {
  description = "Key Vault id for storing secrets for Logic Apps and Azure Functions"
  type        = string
}

variable "private_endpoint_subnet_id" {
  description = "private endpoint subnet"
  type        = string
}

# Variables that apply to specific Azure App services created.
variable "app_services" {
  description = "List of Azure App service configurations to create"
  type = list(object({
    app_service_name           = string
    os_type                    = string
    vnet_integration_subnet_id = string
    client_affinity_enabled    = optional(bool, false)
    application_stack = object({
      dotnet_version      = optional(string, null) # for windows or linux
      dotnet_core_version = optional(string, null) # for windows only
      python_version      = optional(string, null) # for Linux only
    })
    app_settings                         = optional(map(any), null)
    application_registration_client_id   = string
    client_secret_setting_name           = optional(string, null)
    client_secret_certificate_thumbprint = optional(string, null)
    jwt_allowed_groups                   = optional(list(string), null)
    jwt_allowed_client_applications      = optional(list(string), null)
    allowed_groups                       = optional(list(string), null)
    allowed_identities                   = optional(list(string), null)
    allowed_applications                 = optional(list(string), null)
    allowed_audiences                    = optional(list(string), null)
    login_parameters                     = optional(map(string), null)
    use_32_bit_worker                    = optional(bool, false)
    connection_string = optional(list(object({
      name  = string
      type  = optional(string, "Custom")
      value = string
    })), [])
  }))
}

variable "windows_app_service_plan" {
  description = "Azure App service plan configuration to create windows plan"
  type = object({
    ## This is an module internal switch that controls is windows plan resources should be created
    feature_enabled                              = optional(bool, true)
    app_service_plan_sku_name                    = string
    app_service_environment_id                   = optional(string, null)
    maximum_elastic_worker_count_in_elastic_plan = optional(number, null)
    worker_count_in_plan                         = optional(number, null)
    per_site_scaling_enabled                     = optional(bool, null)
    zone_balancing_enabled                       = optional(bool, null)
  })
  default = {
    feature_enabled           = false
    app_service_plan_sku_name = ""
  }
}

variable "linux_app_service_plan" {
  description = "Azure App service plan configuration to create linux plan"
  type = object({
    ## This is an module internal switch that controls is linux plan resources should be created
    feature_enabled                              = optional(bool, true)
    app_service_plan_sku_name                    = string
    app_service_environment_id                   = optional(string, null)
    maximum_elastic_worker_count_in_elastic_plan = optional(number, null)
    worker_count_in_plan                         = optional(number, null)
    per_site_scaling_enabled                     = optional(bool, null)
    zone_balancing_enabled                       = optional(bool, null)
  })
  default = {
    feature_enabled           = false
    app_service_plan_sku_name = ""
  }
}
