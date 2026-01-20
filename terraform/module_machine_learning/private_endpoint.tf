resource "azurerm_private_endpoint" "container_registry" {
  count               = var.landing_zone_network.feature_enabled ? 1 : 0
  name                = var.resource_names.private_endpoint_container_registry
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.machine_learning_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_container_registry.cr.id
    is_manual_connection           = false
    subresource_names              = ["registry"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}

resource "azurerm_private_endpoint" "machine_learning_workspace" {
  count               = var.landing_zone_network.feature_enabled ? 1 : 0
  name                = var.resource_names.private_endpoint_machine_learning_workspace
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.machine_learning_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_machine_learning_workspace.mlworkspace.id
    is_manual_connection           = false
    subresource_names              = ["amlworkspace"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}

resource "azurerm_private_endpoint" "key_vault" {
  count               = var.landing_zone_network.feature_enabled ? 1 : 0
  name                = var.resource_names.private_endpoint_key_vault
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.machine_learning_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_key_vault.keyvault.id
    is_manual_connection           = false
    subresource_names              = ["vault"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}

resource "azurerm_private_endpoint" "storage_account_internal" {
  count               = var.landing_zone_network.feature_enabled ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_internal_blob
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.machine_learning_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.internal.id
    is_manual_connection           = false
    subresource_names              = ["blob"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}

resource "azurerm_private_endpoint" "storage_account_internal_file" {
  count               = var.landing_zone_network.feature_enabled ? 1 : 0
  name                = var.resource_names.private_endpoint_storage_account_internal_file
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.machine_learning_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = var.resource_names.private_service_connection
    private_connection_resource_id = azurerm_storage_account.internal.id
    is_manual_connection           = false
    subresource_names              = ["file"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
