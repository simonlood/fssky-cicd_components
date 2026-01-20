variable "resource_names" {
  description = "Map including resource names"
  type        = map(any)
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Resource location"
  type        = string
}

variable "key_vault" {
  description = "Key Vault id for storing secrets for Logic Apps and Azure Functions"
}

variable "application_insights" {
  description = "Configuration object for Application Insights"
  type = object({
    workspace_id = optional(string)
    scoped_service_name = optional(string, "")
  })
  default = {}
}

variable "app_service_plan_linux" {
  description = "Configuration object for App Service Plan Linux"
  type = object({
    sku_name = optional(string, "Y1")
  })
  default = {}
}

variable "app_service_plan_windows" {
  description = "Configuration object for App Service Plan Windows"
  type = object({
    sku_name = optional(string, "Y1")
  })
  default = {}
}

variable "app_service_plan_workflow" {
  description = "Configuration object for App Service Plan Workflow"
  type = object({
    sku_name                 = optional(string, "WS1")
    per_site_scaling_enabled = optional(bool, false)
  })
  default = {}
}

variable "storage_account_logs" {
  description = "Configuration object for log Storage Account"
  type = object({
    account_tier               = optional(string, "Standard")
    account_replication_type   = optional(string, "LRS")
    private_endpoint_subnet_id = optional(string, null)
    allow_public_endpoint      = optional(bool, true)
  })
  default = {}

  validation {
    condition = (
      var.storage_account_logs.allow_public_endpoint == true ||
      var.storage_account_logs.private_endpoint_subnet_id != null
    )
    error_message = "'private_endpoint_subnet_id' variable must be provided for storage account logs when allow_public_endpoint is set to false."
  }
}

variable "function_apps" {
  description = "List of objects including multiple function app configurations"
  type = list(object({
    function_app_name = string
    app_settings      = map(any)
    os_type           = string

    # optionals
    app_service_id              = optional(string, null)
    functions_extension_version = optional(string, "~4")
    client_certificate_mode     = optional(string, "Optional")
    https_only                  = optional(bool, true)

    private_endpoint_subnet_id = optional(string, null)
    private_endpoint_name      = optional(string, null)
    vnet_integration_subnet_id = optional(string, null)
    public_network_access_enabled = optional(bool, true)
    vnet_image_pull_enabled    = optional(bool, false)

    site_config = optional(object({
      always_on                = optional(bool, false)
      vnet_route_all_enabled   = optional(bool, false)
      ftps_state               = optional(string, "FtpsOnly")
      elastic_instance_minimum = optional(number, 1)

      application_stack = optional(object({
        dotnet_version          = optional(string, null)
        python_version          = optional(string, null)
        powershell_core_version = optional(string, null)
        use_dotnet_isolated_runtime = optional(bool, null)
      }), {})
    }), {})

    auth_settings = optional(object({
      enabled                       = optional(bool, false)
      token_store_enabled           = optional(bool, false)
      issuer                        = optional(string, null)
      runtime_version               = optional(string, null)
      unauthenticated_client_action = optional(string, null)

      active_directory = optional(object({
        client_id                  = optional(string, null)
        allowed_audiences          = optional(list(any), [])
        client_secret_setting_name = optional(string, null)
      }), {})
    }), {})
  }))
  default = []
}

variable "logic_apps" {
  description = "List of objects including multiple logic app configurations"
  type = list(object({
    logic_app_name = string
    app_settings   = map(any)

    # optionals
    app_service_id = optional(string, null)
    version        = optional(string, "~4")
    https_only     = optional(bool, true)

    private_endpoint_subnet_id = optional(string, null)
    private_endpoint_name      = optional(string, null)
    vnet_integration_subnet_id = optional(string, null)
    public_network_access_enabled = optional(bool, true)

    site_config = optional(object({
      always_on                = optional(bool, false)
      elastic_instance_minimum = optional(number, 1)
      vnet_route_all_enabled   = optional(bool, false)
      ftps_state               = optional(string, "FtpsOnly")
      dotnet_framework_version  = optional(string, "v8.0")
      use_32_bit_worker_process = optional(bool, true)
    }), {})
  }))
  default = []
}