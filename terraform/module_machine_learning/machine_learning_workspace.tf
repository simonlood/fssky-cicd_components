resource "azurerm_machine_learning_workspace" "mlworkspace" {
  name                     = var.resource_names.machine_learning_workspace
  resource_group_name      = azurerm_resource_group.machine_learning.name
  location                 = azurerm_resource_group.machine_learning.location
  application_insights_id  = azurerm_application_insights.app_insights.id
  key_vault_id             = azurerm_key_vault.keyvault.id
  storage_account_id       = azurerm_storage_account.internal.id
  container_registry_id    = azurerm_container_registry.cr.id
  tags                     = var.common_tags
  image_build_compute_name = var.resource_names.image_build_compute

  identity {
    type = "SystemAssigned"
  }
}
