# Security policy module

This module create Azure policy defenitions and one initiative from them.

Defenitions include:
- builtin and custom policies that have general security restrictions for resources

Initiative include
- builtin and custom policies with determined setting to deny or audit settings based on the policy or setting where applicaple, some policy is just able to audit and other deny and might have list of allowed values.

# Module call

This example have all tested settings with most Deny options available when tested.

```
module "security" {
  source                    = "../../cicd_components/terraform/module_policy_security"
  management_group_name     = "c1j-core-mg-azure-policy"
  managed_identity_id       = [data.azurerm_user_assigned_identity.policy_umi.id]
  location                  = local.location
  resource_names            = module.resource_names.policy
  allowed_locations         = ["West Europe"]
  protected_environment_tag = "prod"
  allowed_storage_account_sku = [
    "Standard_ZRS",
    "Standard_GRS",
    "Standard_RAGRS",
    "Standard_GZRS",
    "Standard_RAGZRS"
  ]
  allowed_virtual_machine_sku = [
  ]
  enabled_policies = local.enabled_policies
}

locals {
  enabled_policies = {
    audit_that_intergent_traffic_go_to_firewall               = true
    audit_container_instanse_is_deployd_to_virtual_network    = true
    enable_security_center_auto_provisioning_to_log_analytics = true
    allowed_locations                                         = true
    allowed_locations_rg                                      = true
    audit_key_vault_soft_delete                               = true
    deny_storage_account_sku                                  = true
    deny_virtual_machines_sku                                 = true
    audit_storage_account_geo_redundancy                      = true
    enable_sql_database_data_encryption                       = true
    audit_key_vault_deletion_protection                       = true
    enable_sql_server_advanced_data_security                  = true
    audit_blocked_account_read_write_removed_from_resources   = true
    audit_blocked_account_owner_removed_from_resources        = true
    audit_key_vault_certificate_lifetime_action_trigger       = true
    audit_key_vault_certificate_validity_period               = true
    audit_key_vault_secret_lifetime_action_trigger            = true
    audit_key_vault_keys_max_validity_period                  = true
    audit_key_vault_keys_validity                             = true
    audit_key_vault_secret_validity                           = true
    audit_virtual_machines_backup_enabled                     = true
    audit_storage_account_soft_delete                         = true
    enable_key_vault_purge_protection                         = true
    enable_key_vault_soft_delete                              = true
    enable_storage_account_soft_delete                        = true
    protect_from_deletion                                     = true
  }
}
```