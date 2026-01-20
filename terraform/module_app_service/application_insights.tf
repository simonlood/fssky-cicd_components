resource "azurerm_application_insights" "app_insights" {
  name                       = "${var.naming_prefix}-appi-${var.naming_suffix}"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  application_type           = "other"
  workspace_id               = var.workspace_id
  internet_ingestion_enabled = false
  internet_query_enabled     = false

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}
