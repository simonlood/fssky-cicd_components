## --------------------- Group RBACs ----------------------------
# Owner
resource "azurerm_role_assignment" "machine_learning_owner" {
  count                = var.group_role_assignments.machine_learning_owner_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.machine_learning.id
  role_definition_name = "Owner"
  principal_id         = var.group_role_assignments.machine_learning_owner_aad_group.id
}
resource "azurerm_role_assignment" "machine_learning_owner_storage_blob_data_owners" {
  count                = var.group_role_assignments.machine_learning_owner_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.machine_learning.id
  role_definition_name = "Storage Blob Data Owner"
  principal_id         = var.group_role_assignments.machine_learning_owner_aad_group.id
}
resource "azurerm_role_assignment" "machine_learning_owner_aad_group_keyvault_administrator" {
  count                = var.group_role_assignments.machine_learning_owner_aad_group == null ? 0 : 1
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = var.group_role_assignments.machine_learning_owner_aad_group.id
}

# Developer
resource "azurerm_role_assignment" "machine_learning_developers" {
  count                = var.group_role_assignments.machine_learning_developer_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.machine_learning.id
  role_definition_name = "Contributor"
  principal_id         = var.group_role_assignments.machine_learning_developer_aad_group.id
}
## Grants developers data access to all machine_learning (Resource Group scope) storages in dev / test environments
resource "azurerm_role_assignment" "machine_learning_developers_storage_blob_data_owners_devtest" {
  count = alltrue([
    var.group_role_assignments.machine_learning_developer_aad_group != null,
    var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.machine_learning.id
  role_definition_name = "Storage Blob Data Owner"
  principal_id         = var.group_role_assignments.machine_learning_owner_aad_group.id
}
resource "azurerm_role_assignment" "machine_learning_developer_aad_group_keyvault_secret_officer" {
  count = alltrue([
    var.group_role_assignments.machine_learning_developer_aad_group != null,
    var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.group_role_assignments.machine_learning_developer_aad_group.id
}

# Reader
resource "azurerm_role_assignment" "machine_learning_readers" {
  count                = var.group_role_assignments.machine_learning_reader_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.machine_learning.id
  role_definition_name = "Reader"
  principal_id         = var.group_role_assignments.machine_learning_reader_aad_group.id
}
## Grants readers data access to all machine_learning (Resource Group scope) storages in dev / test environments
resource "azurerm_role_assignment" "machine_learning_reader_storage_blob_data_readers_devtest" {
  count = alltrue([
    var.group_role_assignments.machine_learning_reader_aad_group != null,
    var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.machine_learning.id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = var.group_role_assignments.machine_learning_reader_aad_group.id
}
resource "azurerm_role_assignment" "machine_learning_reader_aad_group_keyvault_reader" {
  count = alltrue([
    var.group_role_assignments.machine_learning_reader_aad_group != null,
    var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Reader"
  principal_id         = var.group_role_assignments.machine_learning_reader_aad_group.id
}
