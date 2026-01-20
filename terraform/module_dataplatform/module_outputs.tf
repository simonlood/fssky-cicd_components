
locals {
  outputs = {
    databricks_workspace_etl             = can(azurerm_databricks_workspace.etl[0]) == true ? azurerm_databricks_workspace.etl[0] : null
    storage_account_staging              = azurerm_storage_account.staging
    storage_account_datalake             = azurerm_storage_account.datalake
    storage_account_internal             = azurerm_storage_account.internal
    storage_datalake_filesystem          = azurerm_storage_data_lake_gen2_filesystem.datalake
    data_factory                         = azurerm_data_factory.data_factory
    key_vault                            = azurerm_key_vault.keyvault
    data_factory_linked_service_datalake = can(azurerm_data_factory_linked_service_data_lake_storage_gen2.datalake[0]) == true ? azurerm_data_factory_linked_service_data_lake_storage_gen2.datalake[0] : null
    data_factory_linked_service_staging  = can(azurerm_data_factory_linked_service_azure_blob_storage.staging[0]) == true ? azurerm_data_factory_linked_service_azure_blob_storage.staging[0] : null
    data_factory_linked_service_internal = can(azurerm_data_factory_linked_service_azure_blob_storage.internal[0]) == true ? azurerm_data_factory_linked_service_azure_blob_storage.internal[0] : null
    log_analytics_workspace              = azurerm_log_analytics_workspace.dataplatform
    mssql_server_internal                = can(azurerm_mssql_server.mssql_server_internal[0]) == true ? azurerm_mssql_server.mssql_server_internal[0] : null
    mssql_database_metabase              = can(azurerm_mssql_database.metabase) == true ? azurerm_mssql_database.metabase : null
    mssql_database_data_warehouse        = can(azurerm_mssql_database.data_warehouse) == true ? azurerm_mssql_database.data_warehouse : null
    resource_group                       = azurerm_resource_group.dataplatform
  }
}

output "resources" {
  description = "Resources"
  value       = local.outputs
}
# output "resources_full" {
#   description = "Resources"
#   value       = nonsensitive(jsondecode(jsonencode(local.outputs)))
# }

output "datafactory_managed_private_endpoint_resourceids" {
  value = {
    staging  = can(azurerm_storage_account.staging[0].id) == true ? azurerm_storage_account.staging[0].id :  null
    datalake = can(azurerm_storage_account.datalake[0].id) == true ? azurerm_storage_account.datalake[0].id :  null
    internal = can(azurerm_storage_account.internal[0].id) == true ? azurerm_storage_account.internal[0].id : null
    keyvault = azurerm_key_vault.keyvault.id
  }
}