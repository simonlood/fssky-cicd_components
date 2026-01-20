resource "azurerm_resource_group" "vnet" {
  count    = var.network.feature_enabled ? 1 : 0
  provider = azurerm.landing_zone
  name     = var.resource_names.vnet_rg
  location = var.location
  tags     = var.tags
  lifecycle {
    prevent_destroy = false
  }
}

resource "azurerm_resource_group" "landing_zone" {
  count    = var.landing_zone_type == "resource_group" ? 1 : 0
  provider = azurerm.landing_zone
  name     = var.resource_names.landing_zone_rg
  location = var.location
  tags     = var.tags
  lifecycle {
    prevent_destroy = false
  }
}
