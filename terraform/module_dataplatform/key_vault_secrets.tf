

resource "azurerm_key_vault_secret" "datalake_st_connection_string" {
  count        = var.dataplatform_create_storage_accounts ? 1 : 0
  name         = "tf-st-datalake-connection-string"
  content_type = "Connection string"
  value        = azurerm_storage_account.datalake[0].primary_connection_string
  key_vault_id = azurerm_key_vault.keyvault.id

  depends_on = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}

resource "azurerm_key_vault_secret" "internal_st_connection_string" {
  count        = (var.dataplatform_create_storage_accounts || var.enable_internal_log_export) ? 1 : 0
  name         = "tf-st-internal-connection-string"
  content_type = "Connection string"
  value        = azurerm_storage_account.internal[0].primary_connection_string
  key_vault_id = azurerm_key_vault.keyvault.id
  depends_on   = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}

resource "azurerm_key_vault_secret" "staging_st_connection_string" {
  count        = var.dataplatform_create_storage_accounts ? 1 : 0
  name         = "tf-st-staging-connection-string"
  content_type = "Connection string"
  value        = azurerm_storage_account.staging[0].primary_connection_string
  key_vault_id = azurerm_key_vault.keyvault.id
  depends_on   = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}

#### ---------------------- Conditional secrets -----------------------------------------------------------

resource "azurerm_key_vault_secret" "databricks_etl_workspace_id" {
  count        = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  name         = "tf-databricks-workspace-etl-id"
  content_type = "Databricks workspace id"
  value        = azurerm_databricks_workspace.etl.0.id
  key_vault_id = azurerm_key_vault.keyvault.id
  depends_on   = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}
resource "azurerm_key_vault_secret" "databricks_etl_workspace_url" {
  count        = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  name         = "tf-databricks-workspace-etl-url"
  content_type = "Databricks workspace url"
  value        = azurerm_databricks_workspace.etl.0.id
  key_vault_id = azurerm_key_vault.keyvault.id
  depends_on   = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}

resource "azurerm_key_vault_secret" "metabase_database_connection_string" {
  #count        = can(var.mssql_server_internal_config.metabase) == true ? 1 : 0
   count        = var.mssql_server_internal_config.data_warehouse == null ? 0 : 1
  name         = "tf-sql-metabase-connection-string"
  content_type = "Connection string"
  value        = "Server=${azurerm_mssql_server.mssql_server_internal.0.fully_qualified_domain_name},1433;Database=${azurerm_mssql_database.metabase.0.name};MultipleActiveResultSets=true;Encrypt=True;TrustServerCertificate=true;Connection Timeout=30;"
  key_vault_id = azurerm_key_vault.keyvault.id
  depends_on   = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}

resource "azurerm_key_vault_secret" "data_warehouse_connection_string" {
  #count        = can(var.mssql_server_internal_config.data_warehouse) == true ? 1 : 0
  count        = var.mssql_server_internal_config.data_warehouse == null ? 0 : 1
  name         = "tf-sql-data-warehouse-connection-string"
  content_type = "Connection string"
  value        = "Server=${azurerm_mssql_server.mssql_server_internal.0.fully_qualified_domain_name},1433;Database=${azurerm_mssql_database.data_warehouse.0.name};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;Persist Security Info=False;"
  key_vault_id = azurerm_key_vault.keyvault.id
  depends_on   = [azurerm_role_assignment.service_principal_keyvault_secret_officer]
}
