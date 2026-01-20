## ------------------------------------- Integration runtime --------------------------------
resource "azurerm_data_factory_integration_runtime_azure" "managed_vnet" {
  count = alltrue([
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null
  ]) ? 1 : 0
  name                    = "tf-ir-managed-vnet"
  data_factory_id         = azurerm_data_factory.data_factory.id
  location                = azurerm_data_factory.data_factory.location
  description             = "This Integration runtime is attached to managed vnet. Managed by tf - module_dataplatform"
  virtual_network_enabled = true
}

## ------------------------------------- Private Endpoints --------------------------------

resource "azurerm_data_factory_managed_private_endpoint" "data_lake" {
  count = alltrue([
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null,
    var.dataplatform_create_storage_accounts
  ]) ? 1 : 0
  name               = var.resource_names.private_endpoint_managed_storage_account_datalake_dfs
  data_factory_id    = azurerm_data_factory.data_factory.id
  target_resource_id = azurerm_storage_account.datalake[0].id
  subresource_name   = "dfs"
}
resource "azurerm_data_factory_managed_private_endpoint" "internal_storage_blob" {
  count = alltrue([
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null,
    (var.dataplatform_create_storage_accounts || var.enable_internal_log_export)
  ]) ? 1 : 0
  name               = var.resource_names.private_endpoint_managed_storage_account_internal_blob
  data_factory_id    = azurerm_data_factory.data_factory.id
  target_resource_id = azurerm_storage_account.internal[0].id
  subresource_name   = "blob"
}
resource "azurerm_data_factory_managed_private_endpoint" "staging_storage_blob" {
  count = alltrue([
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null,
    var.dataplatform_create_storage_accounts
  ]) ? 1 : 0
  name               = var.resource_names.private_endpoint_managed_storage_account_staging_blob
  data_factory_id    = azurerm_data_factory.data_factory.id
  target_resource_id = azurerm_storage_account.staging[0].id
  subresource_name   = "blob"
}
resource "azurerm_data_factory_managed_private_endpoint" "key_vault" {
  count = alltrue([
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null
  ]) ? 1 : 0
  name               = var.resource_names.private_endpoint_managed_key_vault
  data_factory_id    = azurerm_data_factory.data_factory.id
  target_resource_id = azurerm_key_vault.keyvault.id
  subresource_name   = "Vault"
  lifecycle {
    # Fixes bug https://github.com/hashicorp/terraform-provider-azurerm/issues/15640
    ignore_changes = [
      fqdns,
    ]
  }
}
resource "azurerm_data_factory_managed_private_endpoint" "internal_sql" {
  count = alltrue([
    var.mssql_server_internal_config.feature_enabled,
    var.landing_zone_network.feature_enabled,
    var.landing_zone_network.dataplatform_private_subnet != null
  ]) ? 1 : 0
  name               = var.resource_names.private_endpoint_managed_sql_server_internal
  data_factory_id    = azurerm_data_factory.data_factory.id
  target_resource_id = azurerm_mssql_server.mssql_server_internal[0].id
  subresource_name   = "sqlServer"
}

