## Secret and ID to key vault
resource "azurerm_key_vault_secret" "key_vault_secret_app_spn_secret" {
  count           = var.backend.key_vault_id != null ? 1 : 0
  provider        = azurerm.management
  name            = var.resource_names.keyvault_cicd_app_secret
  value           = azuread_application_password.iac[0].value
  key_vault_id    = var.backend.key_vault_id
  expiration_date = time_rotating.sp_secrets.rotation_rfc3339 
}
resource "azurerm_key_vault_secret" "key_vault_secret_app_spn_app_id" {
  count           = var.backend.key_vault_id != null ? 1 : 0
  provider        = azurerm.management
  name            = var.resource_names.keyvault_cicd_app_id
  value           = azuread_service_principal.iac.client_id
  key_vault_id    = var.backend.key_vault_id
  expiration_date = time_rotating.sp_secrets.rotation_rfc3339
}
## Additional SPN Secret and ID to key vault
resource "azurerm_key_vault_secret" "additional_app_spn_secret" {
  for_each        = var.backend.key_vault_id != null ? { for additional_cicd_spn in var.additional_cicd_spn : additional_cicd_spn.name => additional_cicd_spn } : {}
  provider        = azurerm.management
  name            = "${each.value.name}-secret"
  value           = azuread_application_password.additional[each.value.name].value
  key_vault_id    = var.backend.key_vault_id
  expiration_date = time_rotating.sp_secrets.rotation_rfc3339
}
resource "azurerm_key_vault_secret" "additional_spn_app_id" {
  for_each        = var.backend.key_vault_id != null ? { for additional_cicd_spn in var.additional_cicd_spn : additional_cicd_spn.name => additional_cicd_spn } : {}
  provider        = azurerm.management
  name            = "${each.value.name}-id"
  value           = azuread_service_principal.additional[each.value.name].client_id
  key_vault_id    = var.backend.key_vault_id
  expiration_date = time_rotating.sp_secrets.rotation_rfc3339
}
