# VNET
## Spoke
resource "azurerm_virtual_network" "app" {
  count               = var.network.feature_enabled ? 1 : 0
  provider            = azurerm.landing_zone
  name                = var.resource_names.vnet
  resource_group_name = azurerm_resource_group.vnet[0].name
  location            = azurerm_resource_group.vnet[0].location
  address_space       = var.network.address_space
  dns_servers         = var.network.dns_servers
  tags                = var.tags
  dynamic "ddos_protection_plan" {
    for_each = var.network.ddos_plan_id != null ? [var.network.ddos_plan_id] : []
    content {
      id     = var.network.ddos_plan_id
      enable = true
    }
  }
  lifecycle {
    prevent_destroy = false
  }
}

# Peerings
## Spoke
resource "azurerm_virtual_network_peering" "spoke" {
  count                        = var.network.feature_enabled && var.network.hub_vnet != null ? 1 : 0
  provider                     = azurerm.landing_zone
  name                         = var.resource_names.hub_peering
  resource_group_name          = azurerm_resource_group.vnet[0].name
  virtual_network_name         = azurerm_virtual_network.app[0].name
  remote_virtual_network_id    = var.network.hub_vnet.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = true
  use_remote_gateways          = var.network.gateway_exists
  lifecycle {
    prevent_destroy = false
  }
}

## Hub
resource "azurerm_virtual_network_peering" "hub" {
  count                        = var.network.feature_enabled && var.network.hub_vnet != null ? 1 : 0
  provider                     = azurerm.connectivity
  name                         = var.resource_names.vnet_peering
  resource_group_name          = var.network.hub_vnet.resource_group_name
  virtual_network_name         = var.network.hub_vnet.name
  remote_virtual_network_id    = azurerm_virtual_network.app[0].id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = true
  use_remote_gateways          = false
  lifecycle {
    prevent_destroy = false
  }
}

# VWAN connections
resource "azurerm_virtual_hub_connection" "hub" {
  count                     = var.network.feature_enabled && var.network.hub_vwan_id != null ? 1 : 0
  provider                  = azurerm.connectivity
  name                      = var.resource_names.vwan_connection
  virtual_hub_id            = var.network.hub_vwan_id
  remote_virtual_network_id = azurerm_virtual_network.app[0].id
  internet_security_enabled = var.network.vwan_internet_security_eanbled
  lifecycle {
    prevent_destroy = false
  }
}

# Routing
resource "azurerm_route_table" "spoke" {
  count               = var.network.firewall_ip == null ? 0 : 1
  provider            = azurerm.landing_zone
  name                = var.resource_names.route_table
  resource_group_name = azurerm_resource_group.vnet[0].name
  location            = azurerm_resource_group.vnet[0].location
  lifecycle {
    prevent_destroy = false
    ignore_changes = [
      tags
    ]
  }
}

resource "azurerm_route" "spoke" {
  count                  = var.network.firewall_ip == null ? 0 : 1
  provider               = azurerm.landing_zone
  name                   = "firewall"
  resource_group_name    = azurerm_resource_group.vnet[0].name
  route_table_name       = azurerm_route_table.spoke[0].name
  address_prefix         = "0.0.0.0/0"
  next_hop_type          = "VirtualAppliance"
  next_hop_in_ip_address = var.network.firewall_ip
}
