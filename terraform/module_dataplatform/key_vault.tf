resource "azurerm_key_vault" "keyvault" {
  name                      = var.resource_names.key_vault
  resource_group_name       = azurerm_resource_group.dataplatform.name
  location                  = azurerm_resource_group.dataplatform.location
  tenant_id                 = data.azurerm_client_config.current.tenant_id
  sku_name                  = "standard"
  enable_rbac_authorization = true
  soft_delete_retention_days = 7

  tags = var.common_tags

  network_acls {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : var.allow_public_endpoint ? "Allow" : "Deny"
    ## Denying AzureServices makes it impossible for AzureDatabricks to read secret through Keyvault backed secret scope. Situation 2022-12 Patrick, Arttu
    bypass   = "AzureServices"
    ip_rules = var.landing_zone_network.firewall_bypass_ips
  }
}

## ----------------------------- Diagnostics settings -------------------------
resource "azurerm_monitor_diagnostic_setting" "keyvault" {
  name                           = "dataplatform_log_analytics"
  target_resource_id             = azurerm_key_vault.keyvault.id
  log_analytics_workspace_id     = azurerm_log_analytics_workspace.dataplatform.id
  enabled_log {
    category_group = "allLogs"
  }

  metric {
    category = "AllMetrics"
  }
}
