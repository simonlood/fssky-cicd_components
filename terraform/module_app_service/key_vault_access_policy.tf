# Grant Key Vault Secrets User role to the app service principal to access the key vault.
resource "azurerm_role_assignment" "linux_app_service_key_vault_access" {
  for_each             = { for app_service in var.app_services : app_service.app_service_name => app_service if lower(app_service.os_type == "linux") }
  scope                = var.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_web_app.this[each.value.app_service_name].identity[0].principal_id
}

resource "azurerm_role_assignment" "windows_app_service_key_vault_access" {
  for_each             = { for app_service in var.app_services : app_service.app_service_name => app_service if lower(app_service.os_type == "windows") }
  scope                = var.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_windows_web_app.this[each.value.app_service_name].identity[0].principal_id
}
