
## --------------------- DATABRICKS RBACs ----------------------------

resource "azurerm_role_assignment" "databricks_resource_group_storage_blob_data_contributor" {
  count                = var.databricks_workspace_etl_config.databricks_service_principal_object_id != null ? 1 : 0
  # count                = var.databricks_workspace_etl_config.use_databricks_service_principal_object_id == true ? 1:0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.databricks_workspace_etl_config.databricks_service_principal_object_id

}
resource "azurerm_role_assignment" "databricks_keyvault_secret_reader" {
  count                = var.databricks_workspace_etl_config.azure_databricks_enterprise_app_object_id != null ? 1 : 0
  # count                = can(var.databricks_workspace_etl_config.azure_databricks_enterprise_app_object_id) == true ? 1 : 0
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets User"
  ## This uses Tenant level registered app to grant access for reading Key Vaults
  principal_id = var.databricks_workspace_etl_config.azure_databricks_enterprise_app_object_id ## AzureDatabricks 
}
