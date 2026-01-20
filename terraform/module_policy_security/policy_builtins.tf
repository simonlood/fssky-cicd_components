data "azurerm_policy_definition" "audit_that_intergent_traffic_go_to_firewall" {
  display_name = "[Preview]: All Internet traffic should be routed via your deployed Azure Firewall"
}

data "azurerm_policy_definition" "audit_container_instanse_is_deployd_to_virtual_network" {
  display_name = "Azure Container Instance container group should deploy into a virtual network"
}

data "azurerm_policy_definition" "enable_security_center_auto_provisioning_to_log_analytics" {
  display_name = "Enable Security Center's auto provisioning of the Log Analytics agent on your subscriptions with default workspace."
}

data "azurerm_policy_definition" "allowed_locations" {
  display_name = "Allowed locations"
}

data "azurerm_policy_definition" "allowed_locations_rg" {
  display_name = "Allowed locations for resource groups"
}

data "azurerm_policy_definition" "audit_key_vault_soft_delete" {
  display_name = "Key vaults should have soft delete enabled"
}

data "azurerm_policy_definition" "deny_storage_account_sku" {
  display_name = "Storage accounts should be limited by allowed SKUs"
}

data "azurerm_policy_definition" "deny_virtual_machines_sku" {
  display_name = "Allowed virtual machine size SKUs"
}

data "azurerm_policy_definition" "audit_storage_account_geo_redundancy" {
  display_name = "Geo-redundant storage should be enabled for Storage Accounts"
}

data "azurerm_policy_definition" "enable_sql_database_data_encryption" {
  display_name = "Deploy SQL DB transparent data encryption"
}

data "azurerm_policy_definition" "audit_key_vault_deletion_protection" {
  display_name = "Key vaults should have deletion protection enabled"
}

data "azurerm_policy_definition" "enable_sql_server_advanced_data_security" {
  display_name = "Deploy Advanced Data Security on SQL servers"
}

data "azurerm_policy_definition" "audit_blocked_account_read_write_removed_from_resources" {
  display_name = "Blocked accounts with read and write permissions on Azure resources should be removed"
}

data "azurerm_policy_definition" "audit_blocked_account_owner_removed_from_resources" {
  display_name = "Blocked accounts with owner permissions on Azure resources should be removed"
}

data "azurerm_policy_definition" "audit_key_vault_certificate_lifetime_action_trigger" {
  display_name = "Certificates should have the specified lifetime action triggers"
}

data "azurerm_policy_definition" "audit_key_vault_certificate_validity_period" {
  display_name = "Certificates should have the specified maximum validity period"
}

data "azurerm_policy_definition" "audit_key_vault_secret_lifetime_action_trigger" {
  display_name = "Secrets should have the specified maximum validity period"
}

data "azurerm_policy_definition" "audit_key_vault_keys_max_validity_period" {
  display_name = "Keys should have the specified maximum validity period"
}

data "azurerm_policy_definition" "audit_key_vault_keys_validity" {
  display_name = "Keys should have more than the specified number of days before expiration"
}

data "azurerm_policy_definition" "audit_key_vault_secret_validity" {
  display_name = "Secrets should have more than the specified number of days before expiration"
}

data "azurerm_policy_definition" "audit_virtual_machines_backup_enabled" {
  display_name = "Azure Backup should be enabled for Virtual Machines"
}
