resource "azurerm_resource_group" "dataplatform" {
  name     = var.resource_names.resource_group
  location = var.resource_location
  tags     = var.common_tags
}