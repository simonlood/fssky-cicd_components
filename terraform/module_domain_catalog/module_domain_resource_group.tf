resource "azurerm_resource_group" "domain" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if domain.data_domain_configuration.feature_enabled }
  location = "westeurope"
  name     = each.value.resource_names.resource_group
}
