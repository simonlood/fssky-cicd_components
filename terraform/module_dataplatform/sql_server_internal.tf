/*
The following scenarios have been tested for whitelisting IP addresses to mssql_server_internal, including adding firewall rules from the solution level.  // Lasse R. 2023-10-04

Public endpoint functionality:
    - azurerm_mssql_server.public_network_access_enabled = true                                         # Allow access from selected networks. Public access is not allowed before firewall rules are added. Required to be true for adding firewall rules.
    - azurerm_mssql_server.public_network_access_enabled = false                                        # Disable public endpoint access completely. Existing firewall rules are preserved, but deactivated. New firewall rules cannot be added while public_network_access_enabled = false.

Scenarios:

1. var.landing_zone_network not provided:                                                               # Allow access from selected networks. SQL only firewall rules must be provided from the solution level.

  - azurerm_mssql_server.public_network_access_enabled = true                                           

2. var.landing_zone_network provided:

	2.1. var.allow_public_endpoint = true, var.landing_zone_network.firewall_bypass_ips = []              # Allow access from selected networks. SQL only firewall rules must be provided from the solution level.
        - azurerm_mssql_server.public_network_access_enabled = true                                     
	2.2. var.allow_public_endpoint = true, var.landing_zone_network.firewall_bypass_ips = [x, y]          # Allow access from selected networks. Common IP whitelist rules from variable firewall_bypass_ips. SQL only firewall rules must be provided from the solution level.
        - azurerm_mssql_server.public_network_access_enabled = true                                     
        - one firewall rule per whitelisted IP
	2.3. var.allow_public_endpoint = false, var.landing_zone_network.firewall_bypass_ips = []             # Disable public endpoint access completely.
        - azurerm_mssql_server.public_network_access_enabled = false                                    
	2.4. var.allow_public_endpoint = false, var.landing_zone_network.firewall_bypass_ips = [x, y]         # Allow access from selected networks. Common IP whitelist rules from variable firewall_bypass_ips. SQL only firewall rules must be provided from the solution level.
        - azurerm_mssql_server.public_network_access_enabled = true                                     
        - one firewall rule per whitelisted IP
*/

resource "azurerm_mssql_server" "mssql_server_internal" {
  count               = var.mssql_server_internal_config.feature_enabled == true ? 1 : 0
  name                = var.resource_names.mssql_server_internal
  resource_group_name = azurerm_resource_group.dataplatform.name
  location            = azurerm_resource_group.dataplatform.location
  minimum_tls_version = "1.2"
  version             = "12.0"

  # See public network access scenarios above when var.landing_zone_network is provided. If Scenario 2.3, then public_network_access_enabled = false, else true.
  public_network_access_enabled = alltrue([
    var.landing_zone_network.feature_enabled,
    var.allow_public_endpoint == false,
    length(var.landing_zone_network.firewall_bypass_ips) == 0
  ]) ? false : true

  tags = var.common_tags

  azuread_administrator {
    azuread_authentication_only = var.mssql_server_internal_config.azuread_authentication_only
    tenant_id                   = data.azurerm_client_config.current.tenant_id
    login_username              = var.group_role_assignments.sql_aad_admin_group.display_name
    object_id                   = var.group_role_assignments.sql_aad_admin_group.object_id
  }
  identity {
    type = "SystemAssigned"
  }
}

# Creates one firewall rule per provided IP in var.landing_zone_network.firewall_bypass_ips
resource "azurerm_mssql_firewall_rule" "firewall_bypass_ips" {
  for_each = alltrue([
    var.mssql_server_internal_config.feature_enabled,
    length(var.landing_zone_network.firewall_bypass_ips) >= 0
  ]) ? toset(var.landing_zone_network.firewall_bypass_ips) : []
  name             = "Terraform managed firewall rule ${each.key}"
  server_id        = azurerm_mssql_server.mssql_server_internal[0].id
  start_ip_address = each.key
  end_ip_address   = each.key
}

resource "azurerm_mssql_database" "metabase" {
  count     = var.mssql_server_internal_config.metabase == null ? 0 : 1
  name      = var.resource_names.mssql_database_metabase
  server_id = azurerm_mssql_server.mssql_server_internal.0.id
  sku_name  = var.mssql_server_internal_config.metabase.sku
  tags      = var.common_tags
}

resource "azurerm_mssql_database" "data_warehouse" {
  count     = var.mssql_server_internal_config.data_warehouse == null ? 0 : 1
  name      = var.resource_names.mssql_database_dw
  server_id = azurerm_mssql_server.mssql_server_internal.0.id
  sku_name  = var.mssql_server_internal_config.data_warehouse.sku
  tags      = merge(var.common_tags, { pauseWhenOutsideOfficeHours = true })

  lifecycle {
    ignore_changes = [
      tags["pauseWhenOutsideOfficeHours"],
    ]
  }
}
