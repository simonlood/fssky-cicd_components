resource "azurerm_role_assignment" "logic_app_standard_key_vault_secrets_user" {
  for_each             = { for logic_app in var.logic_apps : logic_app.logic_app_name => logic_app }
  scope                = var.key_vault
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_logic_app_standard.logic_app_standard[each.value.logic_app_name].identity.0.principal_id
}

resource "azurerm_role_assignment" "linux_function_app_kev_vault_secrets_user" {
  for_each             = { for function_app in var.function_apps : function_app.function_app_name => function_app if lower(function_app.os_type) == "linux" }
  scope                = var.key_vault
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_function_app.this[each.value.function_app_name].identity.0.principal_id
}

resource "azurerm_role_assignment" "windows_function_app_key_vault_secrets_user" {
  for_each             = { for function_app in var.function_apps : function_app.function_app_name => function_app if lower(function_app.os_type) == "windows" }
  scope                = var.key_vault
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_windows_function_app.this[each.value.function_app_name].identity.0.principal_id
}