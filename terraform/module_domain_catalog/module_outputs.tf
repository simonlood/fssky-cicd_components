locals {
  outputs = {
    storage_account_datalake                      = azurerm_storage_account.datalake
    storage_account_staging                       = azurerm_storage_account.staging
    key_vault                                     = azurerm_key_vault.keyvault
    resource_group                                = azurerm_resource_group.domain
    databricks_catalog_domains                    = databricks_catalog.domains
    azurerm_storage_domain_containers             = azurerm_storage_container.domain_storage_container
    databricks_external_location_domain_container = databricks_external_location.domain_container
  }
}

output "resources" {
  description = "Resources"
  value       = local.outputs
}
