resource "azurerm_resource_group" "network_watcher" {
  count    = var.network.create_network_watcher ? 1 : 0
  name     = var.resource_names.network_watcher_rg
  location = var.location
  tags     = var.tags
}

resource "azurerm_network_watcher" "core" {
  count               = var.network.create_network_watcher ? 1 : 0
  name                = var.resource_names.network_watcher
  resource_group_name = azurerm_resource_group.network_watcher[0].name
  location            = azurerm_resource_group.network_watcher[0].location
  tags                = var.tags
}
