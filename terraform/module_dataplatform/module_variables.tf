variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}
variable "resource_location" {
  description = "Location / Region where Dataplatform resources will be deployed"
  type        = string
  default     = "westeurope"
}
variable "datafactory_resource_location" {
  description = "Override for resource_location for data factory"
  type        = string
  default     = null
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

variable "enable_internal_log_export" {
  description = "If Enabled, log analytics workspace exports tables required for DPaaS analytics to internal storage account"
  type        = bool
  default     = false
}

## Conditional resources

variable "databricks_workspace_etl_config" {
  description = "Configuration object for databricks workspace"
  type = object({
    ## This is an module internal switch that controls is databricks resources should be created
    feature_enabled                           = optional(bool, true)
    sku                                       = optional(string, "standard")
    public_network_access_enabled             = optional(bool, true)
    azure_databricks_enterprise_app_object_id = optional(string, null)
    ## This is the service principal that databricks uses to access other azure resources, like datalake.
    databricks_service_principal_object_id = optional(string, null)
    virtual_network_address_space          = optional(list(string), ["10.10.4.0/22"])
    ## Creates exceptions to storage account firewall rules, in order to allow databricks access connectors to access the data
    create_storage_databricks_access_connector_firewall_rules = optional(bool, false)

  })
  default = {
    feature_enabled = false
  }
}

variable "datafactory_create_linked_services" {
  description = "Should ADF linked services will be created for dataplatform internal resources"
  type        = bool
  default     = false
}
variable "datafactory_git_configuration" {
  description = "Configuration object for datafactory version control. If configured, dev environments adf is configured"
  type = object({
    account_name    = string,
    branch_name     = string,
    project_name    = string,
    repository_name = string,
    root_folder     = string
  })
  default = null
}

variable "mssql_server_internal_config" {
  description = "Configuration object for SQL server internal and databases"
  type = object({
    feature_enabled             = optional(bool, true)
    azuread_authentication_only = optional(bool, true)                     # false == mixed mode authentication (AAD + SQL)
    metabase                    = optional(object({ sku = string }), null) # Example: {sku = "S0"}
    data_warehouse              = optional(object({ sku = string }), null) # Example: {sku = "DW100c"}
  })
  default = {
    feature_enabled = false
  }
}

## Permissions
variable "group_role_assignments" {
  description = "Optional data objects for AAD groups used to grant owner, developer and reader access to environments"
  type = object({
    dataplatform_owner_aad_group     = optional(object({ id = string, object_id = string }))
    dataplatform_developer_aad_group = optional(object({ id = string, object_id = string }))
    dataplatform_operator_aad_group  = optional(object({ id = string, object_id = string }))
    dataplatform_reader_aad_group    = optional(object({ id = string, object_id = string }))
    sql_aad_admin_group              = optional(object({ id = string, object_id = string, display_name = string }))
  })
  default = {}

}

## Security decision
variable "allow_public_endpoint" {
  description = "Determines if environment is secured with network settings on the resources"
  type        = bool
  default     = true
}

variable "landing_zone_network" {
  description = <<des
Collection of virtual network and subnet-data objects that are used for dataplatform networking.

firewall_bypass_ips: List of IPv4 addresses that will be added as resource firawall exceptions f.ex firewall_bypass_ips = ["13.80.140.94"]
This automatically enables default rule "Deny"
des

  type = object({
    feature_enabled             = optional(bool, true)
    virtual_network             = optional(object({ id = string, name = string, resource_group_name = string, address_space = list(string), location = string }))
    databricks_host_subnet      = optional(object({ id = string, name = string }))
    databricks_container_subnet = optional(object({ id = string, name = string }))
    dataplatform_private_subnet = optional(object({ id = string, name = string }), null)
    firewall_bypass_ips         = optional(list(string), []) ## Defaults to Empty list, because otherways previously assigned IPs wouldn't be removed.
  })
  default = {
    feature_enabled = false
  }
  validation {
    ## If landing_zone_network is given, it must include all 4 properties.
    condition = var.landing_zone_network.feature_enabled ? alltrue([
      var.landing_zone_network.virtual_network != null,
      var.landing_zone_network.databricks_host_subnet != null,
      var.landing_zone_network.databricks_container_subnet != null
    ]) : true
    error_message = "if landing_zone_network is given, all properties (virtual_network,databricks_host_subnet,databricks_container_subnet) need to have valid values "
  }
}
variable "dataplatform_create_storage_accounts" {
  description = "Should storage accounts be created from dataplatform module, defaults to true"
  type        = bool
  default     = true
}
