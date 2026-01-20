resource "azurerm_resource_group" "machine_learning" {
  name     = var.resource_names.resource_group
  location = var.resource_location
  tags     = var.common_tags
}
