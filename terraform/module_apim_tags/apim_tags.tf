resource "azurerm_api_management_tag" "tag" {
  api_management_id = var.apim_id
  name              = var.name
  display_name      = var.name
}
