data "azurerm_api_management_product" "apim_products" {
  product_id          = each.key
  resource_group_name = var.resource_group_name
  api_management_name = var.apim_name

  for_each = var.api_product_ids
}

resource "azurerm_api_management_product_api" "api_products" {
  api_name            = azurerm_api_management_api.api.name
  product_id          = data.azurerm_api_management_product.apim_products[each.key].product_id
  api_management_name = var.apim_name
  resource_group_name = var.resource_group_name

  for_each = var.api_product_ids
}
