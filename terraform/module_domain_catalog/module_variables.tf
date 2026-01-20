
variable "domains" {
  description = "Configuration objects for domains. Each domain will have it's own catalog, identity and privileges"
  type = list(object({
    domain_name     = string
    owner_aad_group = string
    resource_names = optional(object({
      keyvault                                      = optional(string)
      storage_account                               = optional(string)
      staging_storage_account                       = optional(string)
      resource_group                                = optional(string)
      private_endpoint_keyvault                     = optional(string)
      private_endpoint_storage_account_dfs          = optional(string)
      private_endpoint_storage_account_blob         = optional(string)
      private_endpoint_staging_storage_account_dfs  = optional(string)
      private_endpoint_staging_storage_account_blob = optional(string)
      storage_container                             = optional(string)
      access_connector                              = optional(string)
      storage_credential                            = optional(string)
      storage_external_location                     = optional(string)
    }))
    data_domain_configuration = optional(object({
      key_vault_purge_protection_enabled = optional(bool, true)
      storage_account_data_contributors  = optional(list(string), []) ## List of objectIds to be granted acces to domains data. f.ex Data factory
      feature_enabled                    = optional(bool, true)       ## Used as modules internal feature switch to simplify logic
      ################## STAGING CONTAINER ##################
      staging_storage_account = optional(object({
        feature_enabled = optional(bool, true) ## Used as modules internal feature switch to simplify logic        
        storage_containers = optional(list(object({
          name                                = string
          storage_container_data_contributors = optional(list(string), []) ## List of objectIds to be granted acces to staging data. f.ex Data factory and external SPN
          storage_container_data_readers      = optional(list(string), []) ## List of objectIds to be granted acces to staging data. f.ex Data factory and external SPN
        })), [])
        }), {
        feature_enabled = false ## Feature flag is used to simplify logic for deciding when to create resources.
        }
      )
      ################## STAGING CONTAINER ##################
      group_role_assignments = optional(object({
        developer_aad_group = optional(object({ id = string, object_id = string }))
        owner_aad_group     = optional(object({ id = string, object_id = string }))
      }), {}) ## group_role_assignments defaults to empty object {} in order to enable checking it's nested property in role assignments logic
      }), {
      feature_enabled = false ## Feature flag is used to simplify logic for deciding when to create resources.
    })
    catalog_privilege_grant = optional(list(object({
      principal  = string
      privileges = list(string)
    })), [])
    storage_location_privilege_grant = optional(list(object({
      principal  = string
      privileges = list(string)
    })), [])
  }))
}

variable "common_tags" {
  type    = map(string)
  default = {}
}

variable "storage_account_for_domain_containers" {
  description = "Domains storage account. This is the default location for managed tables and domains data assets"
  type = object({
    id                  = string
    name                = string
    resource_group_name = string
    is_hns_enabled      = bool ## This in only to check that input object is valid azurerm_storage_account
  })
  default = null
}

variable "databricks_metastore" {
  description = "Databricks metastore object."
  type = object({
    id = string
  })
}

variable "access_connector_resource_group" {
  description = <<description
Resource group where domains access connector resources are created.
(Required if data_domain_configurations are not given to all domains) 

Databricks access connectors are created for each configured domain.

If given, the access connectors are created in this resource group. 
Assumes that running identity has RBAC roles to create resources in the resource group
description
  type = object({
    name     = string
    location = string
  })
  default = null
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
    dataplatform_private_subnet = optional(object({ id = string, name = string }))
    firewall_bypass_ips         = optional(list(string), []) ## Defaults to Empty list, because otherways previously assigned IPs wouldn't be removed.
  })
  default = {
    feature_enabled = false
  }
}
variable "allow_public_endpoint" {
  description = "Determines if environment is secured with network settings on the resources"
  type        = bool
  default     = true
}

variable "purview_account" {
  description = "Purview account object."
  type = object({
    feature_enabled  = optional(bool, true)
    managed_identity = optional(string)
  })
  default = {
    feature_enabled = false
  }
}
