resource "azurerm_api_management_api_tag" "api_tags" {
  api_id   = azurerm_api_management_api.api.id
  name     = each.key
  for_each = toset(concat(var.api_tags, var.public_api ? ["public"] : [], ["IaC"]))
}
