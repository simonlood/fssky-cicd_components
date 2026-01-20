resource "azurerm_api_management_named_value" "apim-named-values" {
  name                = each.key
  resource_group_name = var.resource_group_name
  api_management_name = var.apim_name
  display_name        = each.key
  value_from_key_vault {
    secret_id = "${var.keyvault_uri}secrets/${each.value}"
  }
  secret   = "true"
  for_each = var.named_values
}
