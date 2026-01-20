resource "azurerm_application_insights" "app_insights" {
  name                = var.resource_names.application_insights
  resource_group_name = azurerm_resource_group.machine_learning.name
  location            = azurerm_resource_group.machine_learning.location
  application_type    = "other"
  tags                = var.common_tags
}
