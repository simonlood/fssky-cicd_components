resource "azurerm_role_assignment" "linux_app_service_kev_vault_secrets_user" {
  for_each             = { for app_service in var.app_services : app_service.app_service_name => app_service }
  scope                = var.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = lower(each.value.os_type) == "linux" ? azurerm_linux_web_app.this[each.value.app_service_name].identity.0.principal_id : azurerm_windows_web_app.this[each.value.app_service_name].identity.0.principal_id
}
