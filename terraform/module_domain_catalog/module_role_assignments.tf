## --------------------- Group RBACs ----------------------------
### -- Owner ---

resource "azurerm_role_assignment" "owner_resource_group_owner" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if alltrue([
    domain.data_domain_configuration.feature_enabled,
    domain.data_domain_configuration.group_role_assignments.owner_aad_group != null
  ]) }
  scope                = azurerm_resource_group.domain[each.value.domain_name].id
  role_definition_name = "Owner"
  principal_id         = each.value.data_domain_configuration.group_role_assignments.owner_aad_group.id
}
resource "azurerm_role_assignment" "owner_resource_group_data_owner" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if alltrue([
    domain.data_domain_configuration.feature_enabled,
    domain.data_domain_configuration.group_role_assignments.owner_aad_group != null
  ]) }
  scope                = azurerm_resource_group.domain[each.value.domain_name].id
  role_definition_name = "Storage Blob Data Owner"
  principal_id         = each.value.data_domain_configuration.group_role_assignments.owner_aad_group.id
}
resource "azurerm_role_assignment" "owner_resource_group_keyvault_administrator" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if alltrue([
    domain.data_domain_configuration.feature_enabled,
    domain.data_domain_configuration.group_role_assignments.owner_aad_group != null
  ]) }
  scope                = azurerm_resource_group.domain[each.value.domain_name].id
  role_definition_name = "Key Vault Administrator"
  principal_id         = each.value.data_domain_configuration.group_role_assignments.owner_aad_group.id
}

### -- Developer ---
resource "azurerm_role_assignment" "developer_resource_group_contributor" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if alltrue([
    domain.data_domain_configuration.feature_enabled,
    domain.data_domain_configuration.group_role_assignments.developer_aad_group != null
  ]) }
  scope                = azurerm_resource_group.domain[each.value.domain_name].id
  role_definition_name = "Contributor"
  principal_id         = each.value.data_domain_configuration.group_role_assignments.developer_aad_group.id
}
resource "azurerm_role_assignment" "developer_resource_group_data_contributor" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if alltrue([
    domain.data_domain_configuration.feature_enabled,
    domain.data_domain_configuration.group_role_assignments.developer_aad_group != null
  ]) }
  scope                = azurerm_resource_group.domain[each.value.domain_name].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = each.value.data_domain_configuration.group_role_assignments.developer_aad_group.id
}
resource "azurerm_role_assignment" "developer_resource_group_keyvault_secrets_officer" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if alltrue([
    domain.data_domain_configuration.feature_enabled,
    domain.data_domain_configuration.group_role_assignments.developer_aad_group != null
  ]) }
  scope                = azurerm_resource_group.domain[each.value.domain_name].id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = each.value.data_domain_configuration.group_role_assignments.developer_aad_group.id
}

## ----------------------------------- Storage data roles --------------------------
# # These roles can be used to grant f.ex data factory access to the storage.
## This loops through the input list of domain objects and then flattens the lists of storage_account_data_contributors.

locals {
  flat_map_of_domains_and_principals = flatten([
    for domain in var.domains : [
      for object_id in domain.data_domain_configuration.storage_account_data_contributors : {
        domain_name = domain.domain_name
        object_id   = object_id
      }
    ]
  ])
}

resource "azurerm_role_assignment" "storage_container_data_contributor" {
  provider             = azurerm.solution
  for_each             = { for identity in local.flat_map_of_domains_and_principals : "${identity.domain_name}_${identity.object_id}" => identity }
  scope                = azurerm_storage_account.datalake[each.value.domain_name].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = each.value.object_id
}
