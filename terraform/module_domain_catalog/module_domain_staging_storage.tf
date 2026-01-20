## If domain separation is enabled a domain specific data lake storage is created
resource "azurerm_storage_account" "staging" {
  for_each                          = { for domain in var.domains : domain.domain_name => domain if alltrue([domain.data_domain_configuration.feature_enabled, domain.data_domain_configuration.staging_storage_account.feature_enabled]) }
  provider                          = azurerm.solution
  name                              = each.value.resource_names.staging_storage_account
  resource_group_name               = azurerm_resource_group.domain[each.value.domain_name].name
  location                          = azurerm_resource_group.domain[each.value.domain_name].location
  account_kind                      = "StorageV2"
  account_tier                      = "Standard"
  account_replication_type          = "LRS"
  is_hns_enabled                    = true
  shared_access_key_enabled         = false
  allow_nested_items_to_be_public   = false
  default_to_oauth_authentication   = true
  cross_tenant_replication_enabled  = false
  infrastructure_encryption_enabled = true
  tags                              = var.common_tags
  network_rules {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : var.allow_public_endpoint ? "Allow" : "Deny"
    bypass         = ["None", ]
    ip_rules       = var.landing_zone_network.firewall_bypass_ips
    ## This creates firewall rule for databricks access connectors (managed identities)
    private_link_access {
      endpoint_resource_id = "/subscriptions/*/resourcegroups/*/providers/Microsoft.Databricks/accessConnectors/*"
      endpoint_tenant_id   = data.azurerm_client_config.current.tenant_id
    }
  }
  blob_properties {
    delete_retention_policy {
      days = 7
    }
    container_delete_retention_policy {
      days = 7
    }
    last_access_time_enabled = true
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
## This loops through the input list of domain objects and then flattens the lists of staging_storage_account.storage_containers.
locals {
  flat_map_of_staging_containers = flatten([
    for domain in var.domains : [
      for container in domain.data_domain_configuration.staging_storage_account.storage_containers : {
        storage_account = domain.resource_names.staging_storage_account
        container_name  = container.name
      }
    ] if domain.data_domain_configuration.staging_storage_account.feature_enabled
  ])
}
#Storage containers for the staging storage account
resource "azurerm_storage_container" "staging_storage_container" {
  provider             = azurerm.solution
  for_each             = { for container in local.flat_map_of_staging_containers : "${container.storage_account}_${container.container_name}" => container }
  name                 = each.value.container_name
  storage_account_name = each.value.storage_account
}
## This is required, because TF checks container, when dropping.
resource "azurerm_role_assignment" "unity_iac_principal_staging_storage_contributor" {
  provider             = azurerm.solution
  for_each             = { for key, value in azurerm_storage_account.staging : key => value.id }
  scope                = each.value
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}
## This loops through the input list of domain objects and then flattens the lists of staging_storage_account.storage_containers.
locals {
  flat_map_of_staging_container_contributors = flatten([
    for domain in var.domains : [
      for container in domain.data_domain_configuration.staging_storage_account.storage_containers : [
        for object_id in container.storage_container_data_contributors : {
          storage_account = domain.resource_names.staging_storage_account
          container_name  = container.name
          principal_id    = object_id
        }
      ]
    ] if length(domain.data_domain_configuration.staging_storage_account) > 0
  ])
}
resource "azurerm_role_assignment" "staging_storage_container_data_contributor" {
  provider             = azurerm.solution
  for_each             = { for identity in local.flat_map_of_staging_container_contributors : "${identity.storage_account}_${identity.container_name}_${identity.principal_id}" => identity }
  scope                = azurerm_storage_container.staging_storage_container["${each.value.storage_account}_${each.value.container_name}"].id
  role_definition_name = "storage blob data contributor"
  principal_id         = each.value.principal_id
}
## This loops through the input list of domain objects and then flattens the lists of staging_storage_account.storage_containers.
locals {
  flat_map_of_staging_container_readers = flatten([
    for domain in var.domains : [
      for container in domain.data_domain_configuration.staging_storage_account.storage_containers : [
        for object_id in container.storage_container_data_readers : {
          storage_account = domain.resource_names.staging_storage_account
          container_name  = container.name
          principal_id    = object_id
        }
      ]
    ] if length(domain.data_domain_configuration.staging_storage_account) > 0
  ])
}
resource "azurerm_role_assignment" "staging_storage_container_data_reader" {
  provider             = azurerm.solution
  for_each             = { for identity in local.flat_map_of_staging_container_readers : "${identity.storage_account}_${identity.container_name}_${identity.principal_id}" => identity }
  scope                = azurerm_storage_container.staging_storage_container["${each.value.storage_account}_${each.value.container_name}"].id
  role_definition_name = "storage blob data reader"
  principal_id         = each.value.principal_id
}
#------------------STORAGE ACCOUNT ...ststg - staging... PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "storage_account_staging_dfs_private_endpoint" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if
    alltrue([
      var.landing_zone_network.feature_enabled,
      domain.data_domain_configuration.staging_storage_account.feature_enabled
  ]) }
  name                = each.value.resource_names.private_endpoint_staging_storage_account_dfs
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags
  private_service_connection {
    name                           = each.value.resource_names.private_endpoint_staging_storage_account_dfs
    private_connection_resource_id = azurerm_storage_account.staging[each.value.domain_name].id
    is_manual_connection           = false
    subresource_names              = ["dfs"]
  }
  lifecycle {
    ignore_changes = [private_dns_zone_group, tags]
  }
}
resource "azurerm_private_endpoint" "storage_account_staging_blob_private_endpoint" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if
    alltrue([
      var.landing_zone_network.feature_enabled,
      domain.data_domain_configuration.staging_storage_account.feature_enabled
  ]) }
  name                = each.value.resource_names.private_endpoint_staging_storage_account_blob
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags
  private_service_connection {
    name                           = each.value.resource_names.private_endpoint_staging_storage_account_blob
    private_connection_resource_id = azurerm_storage_account.staging[each.value.domain_name].id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }
  lifecycle {
    ignore_changes = [private_dns_zone_group, tags]
  }
}
## module_data_domain_objects
# ## ------------------------------ Storage credentials and external location reference -------------------------
resource "azurerm_role_assignment" "access_connector_domain_mi_staging_storage_contributor" {
  provider             = azurerm.solution
  for_each             = { for domain in var.domains : domain.domain_name => domain if alltrue([domain.data_domain_configuration.feature_enabled, domain.data_domain_configuration.staging_storage_account.feature_enabled]) }
  scope                = azurerm_storage_account.staging[each.value.domain_name].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_databricks_access_connector.access_connector_domain[each.value.domain_name].identity[0].principal_id
}
