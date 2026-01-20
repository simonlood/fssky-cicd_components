
# ## ------------------------------ Access connectors -------------------------
resource "azurerm_databricks_access_connector" "access_connector_domain" {
  provider = azurerm.access_connector
  for_each = { for domain in var.domains : domain.domain_name => domain }
  name     = each.value.resource_names.access_connector
  # if domain separation is aenabled, create resources to domain specific resource group. Else use resource group given as variable
  resource_group_name = each.value.data_domain_configuration.feature_enabled ? azurerm_resource_group.domain[each.value.domain_name].name : var.access_connector_resource_group.name
  location            = each.value.data_domain_configuration.feature_enabled ? azurerm_resource_group.domain[each.value.domain_name].location : var.access_connector_resource_group.location
  identity { type = "SystemAssigned" }
  tags = var.common_tags
}

## ------------------------------ Catalog  -------------------------

resource "databricks_catalog" "domains" {
  for_each      = { for domain in var.domains : domain.domain_name => domain }
  metastore_id  = var.databricks_metastore.id
  name          = each.value.domain_name
  comment       = "this catalog is managed by terraform"
  owner         = each.value["owner_aad_group"]
  storage_root  = "${databricks_external_location.domain_container[each.value.domain_name].url}managed_catalog"
  force_destroy = true
}

# ## ------------------------------ Storage container and path -------------------------

resource "azurerm_storage_container" "domain_storage_container" {
  provider             = azurerm.solution
  for_each             = { for domain in var.domains : domain.domain_name => domain }
  name                 = each.value.resource_names.storage_container
  storage_account_name = each.value.data_domain_configuration.feature_enabled ? azurerm_storage_account.datalake[each.value.domain_name].name : data.azurerm_storage_account.target_datalake[0].name
}
resource "azurerm_storage_data_lake_gen2_path" "managed_catalog" {
  provider           = azurerm.solution
  for_each           = { for domain in var.domains : domain.domain_name => domain }
  filesystem_name    = azurerm_storage_container.domain_storage_container[each.value.domain_name].name
  path               = "managed_catalog"
  resource           = "directory"
  storage_account_id = each.value.data_domain_configuration.feature_enabled ? azurerm_storage_account.datalake[each.value.domain_name].id : data.azurerm_storage_account.target_datalake[0].id
}

# ## ------------------------------ Storage credentials and external location reference -------------------------
resource "databricks_storage_credential" "domain_datalake" {
  for_each = { for domain in var.domains : domain.domain_name => domain }
  owner    = each.value.owner_aad_group
  name     = each.value.resource_names.storage_credential
  azure_managed_identity {
    access_connector_id = azurerm_databricks_access_connector.access_connector_domain[each.value.domain_name].id
  }
  comment       = "Managed identity credential managed by TF"
  force_destroy = true
  force_update  = true
}

resource "azurerm_role_assignment" "access_connector_domain_mi_storage_contributor" {
  provider             = azurerm.solution
  for_each             = { for domain in var.domains : domain.domain_name => domain }
  scope                = azurerm_storage_container.domain_storage_container[each.value.domain_name].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_databricks_access_connector.access_connector_domain[each.value.domain_name].identity[0].principal_id
}

## This is used for creating short lived SAS tokens for users using the datalake
resource "azurerm_role_assignment" "access_connector_domain_mi_storage_delegator" {
  provider             = azurerm.solution
  for_each             = { for domain in var.domains : domain.domain_name => domain }
  scope                = each.value.data_domain_configuration.feature_enabled ? azurerm_storage_account.datalake[each.value.domain_name].id : data.azurerm_storage_account.target_datalake[0].id
  role_definition_name = "Storage Blob Delegator"
  principal_id         = azurerm_databricks_access_connector.access_connector_domain[each.value.domain_name].identity[0].principal_id
}

resource "databricks_external_location" "domain_container" {
  for_each = { for domain in var.domains : domain.domain_name => domain }
  owner    = each.value.owner_aad_group
  name     = each.value.resource_names.storage_external_location
  url = format("abfss://%s@%s/",
    azurerm_storage_container.domain_storage_container[each.value.domain_name].name, ## container name for each domain container
    each.value.data_domain_configuration.feature_enabled ? azurerm_storage_account.datalake[each.value.domain_name].primary_dfs_host : data.azurerm_storage_account.target_datalake[0].primary_dfs_host
  )
  credential_name = databricks_storage_credential.domain_datalake[each.value.domain_name].id
  comment         = "Managed by TF"
  depends_on      = [azurerm_role_assignment.access_connector_domain_mi_storage_contributor, azurerm_storage_data_lake_gen2_path.managed_catalog]

  ## These enable IaC automation. Currently databricks provider/API are not able to properly handle dependency management and prevent re-ceation (because of allegedly nested objects still present)
  skip_validation = true
  force_destroy   = true
  force_update    = true

  lifecycle {
    precondition {
      condition     = can(azurerm_role_assignment.access_connector_domain_mi_storage_contributor[each.value.domain_name].id)
      error_message = "Access connectors storage RBAC is not present"
    }
  }

}
