resource "azurerm_storage_account" "internal" {
  name                             = var.resource_names.storage_account_internal
  resource_group_name              = azurerm_resource_group.machine_learning.name
  location                         = azurerm_resource_group.machine_learning.location
  account_kind                     = "StorageV2"
  account_tier                     = "Standard"
  account_replication_type         = "LRS"
  tags                             = var.common_tags
  shared_access_key_enabled        = true # Required by Machne Learning Workspace
  allow_nested_items_to_be_public  = false
  default_to_oauth_authentication  = true
  cross_tenant_replication_enabled = false
}
resource "azurerm_storage_account_network_rules" "internal" {
  storage_account_id = azurerm_storage_account.internal.id
  default_action     = var.landing_zone_network.feature_enabled == false ? "Allow" : "Deny"
  bypass             = ["AzureServices", ]
  private_link_access {
    endpoint_resource_id = azurerm_machine_learning_workspace.mlworkspace.id
    endpoint_tenant_id   = data.azurerm_subscription.current.tenant_id
  }
}
