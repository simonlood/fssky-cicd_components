## Module uses data object storage if var.access_connector_resource_group

data "azurerm_storage_account" "target_datalake" {
  provider            = azurerm.solution
  count               = var.storage_account_for_domain_containers != null ? 1 : 0
  name                = var.storage_account_for_domain_containers.name
  resource_group_name = var.storage_account_for_domain_containers.resource_group_name
}

## If domain separation is enabled a domain specific data lake storage is created
resource "azurerm_storage_account" "datalake" {
  provider                          = azurerm.solution
  for_each                          = { for domain in var.domains : domain.domain_name => domain if domain.data_domain_configuration.feature_enabled }
  name                              = each.value.resource_names.storage_account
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
  infrastructure_encryption_enabled = false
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
}

## This is required, because TF checks container, when dropping.
resource "azurerm_role_assignment" "unity_iac_principal_storage_contributor" {
  provider             = azurerm.solution
  for_each             = { for key, value in azurerm_storage_account.datalake : key => value.id }
  scope                = each.value
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}
#------------------STORAGE ACCOUNT ...stdatalake... PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "storage_account_datalake_dfs_private_endpoint" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if
    alltrue([
      var.landing_zone_network.feature_enabled,
      domain.data_domain_configuration.feature_enabled
  ]) }
  name                = each.value.resource_names.private_endpoint_storage_account_dfs
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = each.value.resource_names.private_endpoint_storage_account_dfs
    private_connection_resource_id = azurerm_storage_account.datalake[each.value.domain_name].id
    is_manual_connection           = false
    subresource_names              = ["dfs"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
resource "azurerm_private_endpoint" "storage_account_datalake_blob_private_endpoint" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if
    alltrue([
      var.landing_zone_network.feature_enabled,
      domain.data_domain_configuration.feature_enabled
  ]) }
  name                = each.value.resource_names.private_endpoint_storage_account_blob
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = each.value.resource_names.private_endpoint_storage_account_blob
    private_connection_resource_id = azurerm_storage_account.datalake[each.value.domain_name].id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}

