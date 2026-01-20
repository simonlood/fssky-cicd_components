data "azuread_group" "group" {
  display_name = var.name
}

resource "azurerm_api_management_group" "apim_ad_group" {
  name                = replace(var.name, " ", "_")
  resource_group_name = var.resource_group
  api_management_name = var.apim_name
  display_name        = var.name
  external_id         = "aad://mgubc.onmicrosoft.com/groups/${data.azuread_group.group.object_id}"
  description         = data.azuread_group.group.description
  type                = "external"
}
