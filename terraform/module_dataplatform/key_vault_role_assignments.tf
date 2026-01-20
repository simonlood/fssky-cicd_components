## Technical accounts
## KV Reader is required when listing secrets from data factorys UI.
## KV Secret reader is needed to actually read and use the secret value
resource "azurerm_role_assignment" "data_factory_keyvault_secret_reader" {
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_data_factory.data_factory.identity.0.principal_id
}
resource "azurerm_role_assignment" "data_factory_keyvault_reader" {
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Reader"
  principal_id         = azurerm_data_factory.data_factory.identity.0.principal_id
}

resource "azurerm_role_assignment" "service_principal_keyvault_secret_officer" {
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}

## User accounts

resource "azurerm_role_assignment" "dataplatform_owner_aad_group_keyvault_administrator" {
  count                = var.group_role_assignments.dataplatform_owner_aad_group == null ? 0 : 1
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = var.group_role_assignments.dataplatform_owner_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_developer_aad_group_keyvault_secret_officer" {
  count                = var.group_role_assignments.dataplatform_developer_aad_group == null ? 0 : 1
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.group_role_assignments.dataplatform_developer_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_reader_aad_group_keyvault_reader" {
  count                = var.group_role_assignments.dataplatform_reader_aad_group == null ? 0 : 1
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Reader"
  principal_id         = var.group_role_assignments.dataplatform_reader_aad_group.id
}