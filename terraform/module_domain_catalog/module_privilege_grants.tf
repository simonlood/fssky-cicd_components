## Assigns catalog level permissions to given groups

resource "databricks_grants" "domain_catalog" {
  for_each = { for domain in var.domains : domain.domain_name => domain if length(domain.catalog_privilege_grant) > 0 }
  catalog  = databricks_catalog.domains[each.value.domain_name].name

  dynamic "grant" {
    for_each = each.value.catalog_privilege_grant
    content {
      principal  = grant.value.principal
      privileges = grant.value.privileges
    }
  }
  lifecycle {
    replace_triggered_by = [databricks_catalog.domains]
  }
}

resource "databricks_grants" "domain_storage_location" {
  for_each          = { for domain in var.domains : domain.domain_name => domain if length(domain.storage_location_privilege_grant) > 0 }
  external_location = databricks_external_location.domain_container[each.value.domain_name].id

  dynamic "grant" {
    for_each = each.value.storage_location_privilege_grant
    content {
      principal  = grant.value.principal
      privileges = grant.value.privileges
    }
  }
  lifecycle {
    replace_triggered_by = [databricks_external_location.domain_container]
  }
}

## Give permissions to purview account for domain storages
resource "azurerm_role_assignment" "purview_storage_blob_contributor" {
  provider             = azurerm.solution
  for_each             = { for domain in var.domains : domain.domain_name => domain if var.purview_account.feature_enabled }
  scope                = each.value.data_domain_configuration.feature_enabled ? azurerm_storage_account.datalake[each.value.domain_name].id : data.azurerm_storage_account.target_datalake[0].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.purview_account.managed_identity
}
resource "azurerm_role_assignment" "purview_storage_queue_contributor" {
  provider             = azurerm.solution
  for_each             = { for domain in var.domains : domain.domain_name => domain if var.purview_account.feature_enabled }
  scope                = each.value.data_domain_configuration.feature_enabled ? azurerm_storage_account.datalake[each.value.domain_name].id : data.azurerm_storage_account.target_datalake[0].id
  role_definition_name = "Storage Queue Data Contributor"
  principal_id         = var.purview_account.managed_identity
}
