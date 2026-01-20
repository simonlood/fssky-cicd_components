resource "azurerm_application_insights" "app_insights" {
  name                = var.resource_names.application_insights
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "other"
  workspace_id        = var.application_insights.workspace_id

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

resource "azurerm_monitor_private_link_scoped_service" "central_application_logs" {
  count               = length(var.application_insights.scoped_service_name) > 0 ? 1 : 0
  provider            = azurerm.connectivity
  name                = var.application_insights.scoped_service_name
  resource_group_name = "fs-core-rg-connectivity"
  scope_name          = "fs-core-ampls"
  linked_resource_id  = azurerm_application_insights.app_insights.id
}