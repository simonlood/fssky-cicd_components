output "outputs" {
  description = "A complex map containing useful data for resources"
  value = {
    apim_api        = azurerm_api_management_api.api
    api_version_set = azurerm_api_management_api_version_set.api_version_set
  }
}
