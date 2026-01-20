#------------------KEY VAULT PRIVATE ENDPOINT--------------------
resource "azurerm_private_endpoint" "key_vault_private_endpoint" {
  count               = var.landing_zone_network.feature_enabled && var.landing_zone_network.dataplatform_private_subnet != null ? 1 : 0
  name                = var.resource_names.private_endpoint_key_vault
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_key_vault.keyvault.id
    is_manual_connection           = false
    subresource_names              = ["Vault"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}

#------------------STORAGE ACCOUNT ...stdatalake... PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "storage_account_datalake_dfs_private_endpoint" {
  count               = alltrue([var.landing_zone_network.feature_enabled, (var.landing_zone_network.dataplatform_private_subnet != null), var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_datalake_dfs
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.datalake[0].id
    is_manual_connection           = false
    subresource_names              = ["dfs"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
#------------------STORAGE ACCOUNT ...stdatalake_blob... PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "storage_account_datalake_blob_private_endpoint" {
  count               = alltrue([var.landing_zone_network.feature_enabled, (var.landing_zone_network.dataplatform_private_subnet != null), var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_datalake_blob
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.datalake[0].id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
#------------------STORAGE ACCOUNT ...stinternal... PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "storage_account_internal_private_endpoint" {
  count               = alltrue([var.landing_zone_network.feature_enabled, (var.landing_zone_network.dataplatform_private_subnet != null), (var.dataplatform_create_storage_accounts || var.enable_internal_log_export)]) ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_internal_blob
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.internal[0].id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
resource "azurerm_private_endpoint" "storage_account_internal_dfs_private_endpoint" {
  count               = alltrue([var.landing_zone_network.feature_enabled, (var.landing_zone_network.dataplatform_private_subnet != null), (var.dataplatform_create_storage_accounts || var.enable_internal_log_export)]) ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_internal_dfs
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.internal[0].id
    is_manual_connection           = false
    subresource_names              = ["dfs"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
#------------------STORAGE ACCOUNT ...ststaging... PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "storage_account_staging_private_endpoint" {
  count               = alltrue([var.landing_zone_network.feature_enabled, (var.landing_zone_network.dataplatform_private_subnet != null), var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_staging_blob
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.staging[0].id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
resource "azurerm_private_endpoint" "storage_account_staging_dfs_private_endpoint" {
  count               = alltrue([var.landing_zone_network.feature_enabled, (var.landing_zone_network.dataplatform_private_subnet != null), var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_staging_dfs
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.staging[0].id
    is_manual_connection           = false
    subresource_names              = ["dfs"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
#------------------DATA FACTORY PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "data_factory_private_endpoint" {
  count               = var.landing_zone_network.feature_enabled && var.landing_zone_network.dataplatform_private_subnet != null ? 1 : 0
  name                = var.resource_names.private_endpoint_data_factory
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_data_factory.data_factory.id
    is_manual_connection           = false
    subresource_names              = ["dataFactory"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
#------------------DATA FACTORY PORTAL PRIVATE ENDPOINT---------------
resource "azurerm_private_endpoint" "data_factory_portal_private_endpoint" {
  count               = var.landing_zone_network.feature_enabled && var.landing_zone_network.dataplatform_private_subnet != null ? 1 : 0
  name                = var.resource_names.private_endpoint_data_factory_portal
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_data_factory.data_factory.id
    is_manual_connection           = false
    subresource_names              = ["portal"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
#------------------AZURE SQL ENDPOINT---------------
resource "azurerm_private_endpoint" "data_sql_server_private_endpoint" {
    count              = alltrue([
    var.mssql_server_internal_config.feature_enabled,
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null
    ]) ? 1 : 0
  name                = var.resource_names.private_endpoint_sql_server_internal
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_mssql_server.mssql_server_internal[0].id
    is_manual_connection           = false
    subresource_names              = ["sqlserver"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
