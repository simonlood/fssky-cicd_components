
locals {
  outputs = {
    resource_group             = azurerm_resource_group.machine_learning
    storage_account_internal   = azurerm_storage_account.internal
    key_vault                  = azurerm_key_vault.keyvault
    container_registry         = azurerm_container_registry.cr
    application_insights       = azurerm_application_insights.app_insights
    machine_learning_workspace = azurerm_machine_learning_workspace.mlworkspace
  }
}

output "resources" {
  description = "Resources"
  value       = local.outputs
}
