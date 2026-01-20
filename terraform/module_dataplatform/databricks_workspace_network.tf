
## -------------------------------- VNET ------------------------------------

resource "azurerm_virtual_network" "dataplatform" {
  ## Virtual network is created from module only for databricks resources in the case when no network requirements exists. If network resources are not defined, databricks workspace creates ones with default naming rules.
  count = alltrue([
    var.databricks_workspace_etl_config.feature_enabled,
    var.landing_zone_network.feature_enabled == false
  ]) ? 1 : 0
  name                = var.resource_names.virtual_network
  resource_group_name = azurerm_resource_group.dataplatform.name
  location            = azurerm_resource_group.dataplatform.location
  address_space       = var.databricks_workspace_etl_config.virtual_network_address_space

  tags = var.common_tags
}

## -------------------------------- Subnets ------------------------------------

resource "azurerm_subnet" "databricks_host" {
  count = alltrue([
    var.databricks_workspace_etl_config.feature_enabled,
    var.landing_zone_network.feature_enabled == false
  ]) ? 1 : 0
  name                 = var.resource_names.subnet_databricks_host
  address_prefixes     = [cidrsubnet(azurerm_virtual_network.dataplatform[0].address_space.0, 2, 0)]
  resource_group_name  = var.landing_zone_network.virtual_network == null ? azurerm_resource_group.dataplatform.name : var.landing_zone_network.virtual_network.resource_group_name
  virtual_network_name = var.landing_zone_network.virtual_network == null ? azurerm_virtual_network.dataplatform[0].name : var.landing_zone_network.virtual_network.name
  delegation {
    name = "databricks-delegation"
    service_delegation {
      name = "Microsoft.Databricks/workspaces"
      actions = [
        "Microsoft.Network/virtualNetworks/subnets/join/action",
        "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
        "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action",
      ]
    }
  }
}

resource "azurerm_subnet" "databricks_container" {
  count = alltrue([
    var.databricks_workspace_etl_config.feature_enabled,
    var.landing_zone_network.feature_enabled == false
  ]) ? 1 : 0
  name                 = var.resource_names.subnet_databricks_container
  address_prefixes     = [cidrsubnet(azurerm_virtual_network.dataplatform[0].address_space.0, 2, 1)]
  resource_group_name  = var.landing_zone_network.virtual_network == null ? azurerm_resource_group.dataplatform.name : var.landing_zone_network.virtual_network.resource_group_name
  virtual_network_name = var.landing_zone_network.virtual_network == null ? azurerm_virtual_network.dataplatform[0].name : var.landing_zone_network.virtual_network.name
  delegation {
    name = "databricks-delegation"
    service_delegation {
      name = "Microsoft.Databricks/workspaces"
      actions = [
        "Microsoft.Network/virtualNetworks/subnets/join/action",
        "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
        "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action",
      ]
    }
  }
}

## ----------------------------- Network Security Groups ------------------------------------------- 

resource "azurerm_network_security_group" "databricks_container" {
  count               = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  name                = var.resource_names.network_security_group_databricks_container
  resource_group_name = var.landing_zone_network.feature_enabled ? var.landing_zone_network.virtual_network.resource_group_name : azurerm_resource_group.dataplatform.name
  location            = azurerm_resource_group.dataplatform.location
  tags                = merge(var.common_tags,{ "managedBy" : "Databricks Workspace", "createdBy" : "terraform - c1 module_dataplatform" })
}

resource "azurerm_network_security_group" "databricks_host" {
  count               = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  name                = var.resource_names.network_security_group_databricks_host
  resource_group_name = var.landing_zone_network.feature_enabled ? var.landing_zone_network.virtual_network.resource_group_name : azurerm_resource_group.dataplatform.name
  location            = azurerm_resource_group.dataplatform.location
  tags                = merge(var.common_tags,{ "managedBy" : "Databricks Workspace", "createdBy" : "terraform - c1 module_dataplatform" })
}

resource "azurerm_subnet_network_security_group_association" "databricks_host_nsg_binding" {
  count                     = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  subnet_id                 = var.landing_zone_network.feature_enabled ? var.landing_zone_network.databricks_host_subnet.id : azurerm_subnet.databricks_host[0].id
  network_security_group_id = azurerm_network_security_group.databricks_host[0].id
}

resource "azurerm_subnet_network_security_group_association" "databricks_container_nsg_binding" {
  count                     = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  subnet_id                 = var.landing_zone_network.feature_enabled ? var.landing_zone_network.databricks_container_subnet.id : azurerm_subnet.databricks_container[0].id
  network_security_group_id = azurerm_network_security_group.databricks_container[0].id
}
