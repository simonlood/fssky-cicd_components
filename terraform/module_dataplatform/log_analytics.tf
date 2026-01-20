resource "azurerm_log_analytics_workspace" "dataplatform" {
  name                = var.resource_names.log_analytics_workspace
  resource_group_name = azurerm_resource_group.dataplatform.name
  location            = azurerm_resource_group.dataplatform.location
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags                = var.common_tags
}

resource "azurerm_log_analytics_data_export_rule" "dataplatform_analytics" {
  count                   = (var.dataplatform_create_storage_accounts || var.enable_internal_log_export) ? 1 : 0
  name                    = "dataplatform-analytics"
  resource_group_name     = azurerm_resource_group.dataplatform.name
  workspace_resource_id   = azurerm_log_analytics_workspace.dataplatform.id
  destination_resource_id = azurerm_storage_account.internal[0].id
  table_names             = ["ADFPipelineRun", "ADFActivityRun", "ADFTriggerRun", "Usage"]
  enabled                 = var.enable_internal_log_export
}
