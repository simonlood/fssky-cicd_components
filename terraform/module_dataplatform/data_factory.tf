resource "azurerm_data_factory" "data_factory" {
  name                            = var.resource_names.data_factory
  resource_group_name             = azurerm_resource_group.dataplatform.name
  location                        = var.datafactory_resource_location != null ? var.datafactory_resource_location : azurerm_resource_group.dataplatform.location
  managed_virtual_network_enabled = var.landing_zone_network.feature_enabled
  public_network_enabled          = var.landing_zone_network.feature_enabled ? false : var.allow_public_endpoint # Please note that disabling public network access is only applicable to Self-hosted Integration Runtime, not to Azure Integration Runtime and Azure SSIS Integration Runtime.

  tags = var.common_tags

  identity {
    type = "SystemAssigned"
  }
  global_parameter {
    name  = "environment"
    type  = "String"
    value = var.environment_type
  }
  global_parameter {
    name  = "azure_subscription_id"
    type  = "String"
    value = data.azurerm_client_config.current.subscription_id
  }
  dynamic "vsts_configuration" {

    for_each = alltrue([
      var.datafactory_git_configuration != null,
    var.environment_type == "dev"]) ? [1] : []

    content {
      tenant_id       = data.azurerm_client_config.current.tenant_id
      account_name    = var.datafactory_git_configuration.account_name
      branch_name     = var.datafactory_git_configuration.branch_name
      project_name    = var.datafactory_git_configuration.project_name
      repository_name = var.datafactory_git_configuration.repository_name
      root_folder     = var.datafactory_git_configuration.root_folder
    }
  }
  lifecycle {
    ignore_changes = [
    ]
  }
}
## ----------------------------- Diagnostics settings -------------------------
resource "azurerm_monitor_diagnostic_setting" "data_factory" {
  name                           = "dataplatform_log_analytics"
  target_resource_id             = azurerm_data_factory.data_factory.id
  log_analytics_workspace_id     = azurerm_log_analytics_workspace.dataplatform.id
  log_analytics_destination_type = "Dedicated"
  enabled_log {
    category_group = "allLogs"
  }

  metric {
    category = "AllMetrics"
  }
}