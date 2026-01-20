## ----------------------------- Databricks deployment ------------------------------------------- 
resource "azurerm_databricks_workspace" "etl" {
  count                                 = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  name                                  = var.resource_names.databricks_workspace_etl
  resource_group_name                   = azurerm_resource_group.dataplatform.name
  location                              = azurerm_resource_group.dataplatform.location
  sku                                   = var.databricks_workspace_etl_config.sku
  public_network_access_enabled         = var.databricks_workspace_etl_config.public_network_access_enabled
  network_security_group_rules_required = var.databricks_workspace_etl_config.public_network_access_enabled ? "AllRules" : "NoAzureDatabricksRules"
  managed_resource_group_name           = var.resource_names.resource_group_dbr_managed_etl

  custom_parameters {
    virtual_network_id                                   = var.landing_zone_network.feature_enabled ? var.landing_zone_network.virtual_network.id : azurerm_virtual_network.dataplatform[0].id
    public_subnet_name                                   = var.landing_zone_network.feature_enabled ? var.landing_zone_network.databricks_host_subnet.name : azurerm_subnet.databricks_host[0].name
    private_subnet_name                                  = var.landing_zone_network.feature_enabled ? var.landing_zone_network.databricks_container_subnet.name : azurerm_subnet.databricks_container[0].name
    no_public_ip                                         = true
    public_subnet_network_security_group_association_id  = azurerm_subnet_network_security_group_association.databricks_host_nsg_binding[0].id
    private_subnet_network_security_group_association_id = azurerm_subnet_network_security_group_association.databricks_container_nsg_binding[0].id
  }

  tags = var.common_tags

  # Network security groups need to be allocated before databricks can be provisioned.
  # NSGs and bindings are defined in -> databricks_workspace_network.tf
  depends_on = [
    azurerm_subnet_network_security_group_association.databricks_host_nsg_binding[0],
    azurerm_subnet_network_security_group_association.databricks_container_nsg_binding[0],
  ]
}


## ----------------------------- Diagnostics settings -------------------------
resource "azurerm_monitor_diagnostic_setting" "databricks_etl" {
  name = "dataplatform_log_analytics"
  count = alltrue([
    var.databricks_workspace_etl_config.feature_enabled,
    var.databricks_workspace_etl_config.sku == "premium" ## Logging is supported only for premium workspaces 2023-05 - PAtrick
  ]) ? 1 : 0
  log_analytics_workspace_id     = azurerm_log_analytics_workspace.dataplatform.id
  target_resource_id             = azurerm_databricks_workspace.etl[0].id
  enabled_log {
    category_group = "allLogs"
  }
}
