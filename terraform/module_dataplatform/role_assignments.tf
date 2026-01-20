## --------------------- Terraform client RBACs ----------------------------
resource "azurerm_role_assignment" "dataplatform_rg_data_owner_for_terraform_client" {
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Storage Blob Data Owner"
  principal_id         = data.azurerm_client_config.current.object_id
}

## --------------------- DATA FACTORY RBACs ----------------------------
resource "azurerm_role_assignment" "data_factory_resource_group_storage_blob_data_contributor" {
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_data_factory.data_factory.identity.0.principal_id
}
resource "azurerm_role_assignment" "data_factory_databricks_contributor" {
  count                = var.databricks_workspace_etl_config.feature_enabled ? 1 : 0
  scope                = azurerm_databricks_workspace.etl.0.id
  role_definition_name = "Contributor"
  principal_id         = azurerm_data_factory.data_factory.identity.0.principal_id
}


## --------------------- Group RBACs ----------------------------
### -- Owner ---
resource "azurerm_role_assignment" "dataplatform_owner" {
  count                = var.group_role_assignments.dataplatform_owner_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Owner"
  principal_id         = var.group_role_assignments.dataplatform_owner_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_owner_storage_blob_data_owners" {
  count                = var.group_role_assignments.dataplatform_owner_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Storage Blob Data Owner"
  principal_id         = var.group_role_assignments.dataplatform_owner_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_owner_key_kault_administrator" {
  count                = var.group_role_assignments.dataplatform_owner_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = var.group_role_assignments.dataplatform_owner_aad_group.id
}
### -- Developer ---
resource "azurerm_role_assignment" "dataplatform_developers" {
  count = alltrue([
    var.group_role_assignments.dataplatform_developer_aad_group != null,
  var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Contributor"
  principal_id         = var.group_role_assignments.dataplatform_developer_aad_group.id
}
## Grants developers data access to all dataplatform (Resource Group scope) storages in dev / test environments
resource "azurerm_role_assignment" "dataplatform_developers_storage_blob_data_contributor_devtest" {
  count = alltrue([
    var.group_role_assignments.dataplatform_developer_aad_group != null,
  var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = var.group_role_assignments.dataplatform_developer_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_developers_key_vault_secrets_officer_devtest" {
  count = alltrue([
    var.group_role_assignments.dataplatform_developer_aad_group != null,
  var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.group_role_assignments.dataplatform_developer_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_developers_reader_prod" {
  count = alltrue([
    var.group_role_assignments.dataplatform_developer_aad_group != null,
  var.environment_type == "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Reader"
  principal_id         = var.group_role_assignments.dataplatform_developer_aad_group.id
}
### -- Reader ---
resource "azurerm_role_assignment" "dataplatform_readers" {
  count                = var.group_role_assignments.dataplatform_reader_aad_group == null ? 0 : 1
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Reader"
  principal_id         = var.group_role_assignments.dataplatform_reader_aad_group.id
}
## Grants readers data access to all dataplatform (Resource Group scope) storages in dev / test environments
resource "azurerm_role_assignment" "dataplatform_reader_storage_blob_data_readers_devtest" {
  count = alltrue([
    var.group_role_assignments.dataplatform_reader_aad_group != null,
  var.environment_type != "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = var.group_role_assignments.dataplatform_reader_aad_group.id
}
### -- Operator ---
resource "azurerm_role_assignment" "dataplatform_operator_reader_prod" {
  count = alltrue([
    var.group_role_assignments.dataplatform_operator_aad_group != null,
  var.environment_type == "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "Reader"
  principal_id         = var.group_role_assignments.dataplatform_operator_aad_group.id
}
resource "azurerm_role_assignment" "dataplatform_operator_data_factory_contributor_prod" {
  count = alltrue([
    var.group_role_assignments.dataplatform_operator_aad_group != null,
  var.environment_type == "prod"]) ? 1 : 0
  scope                = azurerm_resource_group.dataplatform.id
  role_definition_name = "data factory contributor"
  principal_id         = var.group_role_assignments.dataplatform_operator_aad_group.id
}
