resource "azurerm_data_factory_linked_service_data_lake_storage_gen2" "datalake" {
  count                    = alltrue([var.datafactory_create_linked_services, var.landing_zone_network.feature_enabled, var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                     = format("tf_ls_vnet_%s", trimsuffix(azurerm_storage_account.datalake[0].name, var.environment_type))
  data_factory_id          = azurerm_data_factory.data_factory.id
  use_managed_identity     = true
  url                      = azurerm_storage_account.datalake[0].primary_dfs_endpoint
  integration_runtime_name = azurerm_data_factory_integration_runtime_azure.managed_vnet[0].name
}
resource "azurerm_data_factory_linked_service_azure_blob_storage" "staging" {
  count                    = alltrue([var.datafactory_create_linked_services, var.landing_zone_network.feature_enabled, var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                     = format("tf_ls_vnet_%s", trimsuffix(azurerm_storage_account.staging[0].name, var.environment_type))
  data_factory_id          = azurerm_data_factory.data_factory.id
  use_managed_identity     = true
  service_endpoint         = azurerm_storage_account.staging[0].primary_blob_endpoint
  integration_runtime_name = azurerm_data_factory_integration_runtime_azure.managed_vnet[0].name
}
resource "azurerm_data_factory_linked_service_azure_blob_storage" "internal" {
  count                    = alltrue([var.datafactory_create_linked_services, var.landing_zone_network.feature_enabled, var.dataplatform_create_storage_accounts]) ? 1 : 0
  name                     = format("tf_ls_vnet_%s", trimsuffix(azurerm_storage_account.internal[0].name, var.environment_type))
  data_factory_id          = azurerm_data_factory.data_factory.id
  use_managed_identity     = true
  service_endpoint         = azurerm_storage_account.internal[0].primary_blob_endpoint
  integration_runtime_name = azurerm_data_factory_integration_runtime_azure.managed_vnet[0].name
}


resource "azurerm_data_factory_linked_service_key_vault" "keyvault" {
  count                    = alltrue([var.datafactory_create_linked_services, var.landing_zone_network.feature_enabled]) ? 1 : 0
  name                     = trimsuffix(format("tf_ls_vnet_%s", replace(trimsuffix(azurerm_key_vault.keyvault.name, var.environment_type), "-", "_")), "_")
  data_factory_id          = azurerm_data_factory.data_factory.id
  key_vault_id             = azurerm_key_vault.keyvault.id
  integration_runtime_name = azurerm_data_factory_integration_runtime_azure.managed_vnet[0].name
  depends_on = [
    azurerm_data_factory_integration_runtime_azure.managed_vnet
  ]
}

