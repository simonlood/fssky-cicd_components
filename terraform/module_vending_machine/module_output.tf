
locals {
  outputs = {
    azurerm_route_table                 = can(azurerm_route_table.spoke[0]) ? azurerm_route_table.spoke[0] : null
    azurerm_virtual_network             = can(azurerm_virtual_network.app[0]) ? azurerm_virtual_network.app[0] : null
    azurerm_resource_group_vnet         = can(azurerm_resource_group.vnet[0]) ? azurerm_resource_group.vnet[0] : null
    azurerm_resource_group_landing_zone = can(azurerm_resource_group.landing_zone[0]) ? azurerm_resource_group.landing_zone[0] : null
    azurerm_key_vault_secret_spn_id     = can(azurerm_key_vault_secret.key_vault_secret_app_spn_app_id[0]) ? azurerm_key_vault_secret.key_vault_secret_app_spn_app_id[0] : null
    azurerm_key_vault_secret_spn_secret = can(azurerm_key_vault_secret.key_vault_secret_app_spn_secret[0]) ? azurerm_key_vault_secret.key_vault_secret_app_spn_secret[0] : null
  }
}

output "resources" {
  description = "Resources"
  value       = local.outputs
}

output "service_principal" {
  value = azuread_service_principal.iac
}

output "additional_service_principals" {
  description = "Additional service principals created by the module"
  value       = azuread_service_principal.additional
}
