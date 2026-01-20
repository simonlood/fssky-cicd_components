resource "azurerm_key_vault" "keyvault" {
  name                            = var.resource_names.key_vault
  location                        = azurerm_resource_group.machine_learning.location
  resource_group_name             = azurerm_resource_group.machine_learning.name
  tenant_id                       = data.azurerm_client_config.current.tenant_id
  enabled_for_template_deployment = true
  sku_name                        = "standard"
  enable_rbac_authorization       = true
  purge_protection_enabled        = true # Machine learning workspace requires purge procettion and sets it true if not already set
  tags                            = var.common_tags
  network_acls {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : "Deny"
    bypass         = "AzureServices"
    ## Denying AzureServices makes it impossible for Machine Learning workspace to use Key Vault. Situation 2023-11 Juha
    ip_rules = var.landing_zone_network.firewall_bypass_ips
  }
}

resource "azurerm_role_assignment" "service_principal_keyvault_secret_officer" {
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}
