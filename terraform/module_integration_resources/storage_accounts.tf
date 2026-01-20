resource "azurerm_storage_account" "storage_account_logs" {
  name                            = var.resource_names.storage_account_log
  resource_group_name             = var.resource_group_name
  location                        = var.location
  account_kind                    = "StorageV2"
  allow_nested_items_to_be_public = false
  account_tier                    = var.storage_account_logs.account_tier
  account_replication_type        = var.storage_account_logs.account_replication_type
  public_network_access_enabled   = var.storage_account_logs.private_endpoint_subnet_id == null ? true : var.storage_account_logs.allow_public_endpoint ? true : false

  network_rules {
    default_action = var.storage_account_logs.private_endpoint_subnet_id == null ? "Allow" : var.storage_account_logs.allow_public_endpoint ? "Allow" : "Deny"
  }

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

resource "azurerm_storage_share" "logic_app_standard" {
  for_each             = { for logic_app in var.logic_apps : logic_app.logic_app_name => logic_app }
  name                 = "${each.value.logic_app_name}-content"
  storage_account_name = azurerm_storage_account.storage_account_logs.name
  quota                = "5120"
}