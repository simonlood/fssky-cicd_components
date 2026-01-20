## Developer groups access rights

resource "azurerm_role_assignment" "key_vault_developer_id_user" {
  for_each             = var.backend.key_vault_id != null ? { for developer in var.developer_groups : developer.display_name => developer } : {}
  scope                = azurerm_key_vault_secret.key_vault_secret_app_spn_app_id[0].resource_versionless_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = each.value.object_id
}

resource "azurerm_role_assignment" "key_vault_developer_secret_user" {
  for_each             = var.backend.key_vault_id != null ? { for developer in var.developer_groups : developer.display_name => developer } : {}
  scope                = azurerm_key_vault_secret.key_vault_secret_app_spn_secret[0].resource_versionless_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = each.value.object_id
}

resource "azurerm_role_assignment" "developer_groups_contributor_rg_or_sub" {
  for_each             = { for developer in var.developer_groups : developer.display_name => developer }
  provider             = azurerm.landing_zone
  scope                = var.landing_zone_type == "resource_group" ? azurerm_resource_group.landing_zone[0].id : data.azurerm_subscription.landing_zone.id
  role_definition_name = "contributor"
  principal_id         = each.value.object_id
}

resource "azurerm_role_assignment" "developer_groups_vnet_rg_reader" {
  for_each             = { for developer in var.developer_groups : developer.display_name => developer if var.network.feature_enabled && var.landing_zone_type == "resource_group" }
  scope                = azurerm_resource_group.vnet[0].id
  role_definition_name = "reader"
  principal_id         = each.value.object_id
}

# Reader groups access rights

resource "azurerm_role_assignment" "reader_groups_reader_rg_or_sub" {
  for_each             = { for reader in var.reader_groups : reader.display_name => reader }
  provider             = azurerm.landing_zone
  scope                = var.landing_zone_type == "resource_group" ? azurerm_resource_group.landing_zone[0].id : data.azurerm_subscription.landing_zone.id
  role_definition_name = "reader"
  principal_id         = each.value.object_id
}

resource "azurerm_role_assignment" "reader_groups_rg_reader" {
  for_each             = { for reader in var.reader_groups : reader.display_name => reader if var.network.feature_enabled && var.landing_zone_type == "resource_group" }
  scope                = azurerm_resource_group.vnet[0].id
  role_definition_name = "reader"
  principal_id         = each.value.object_id
}
