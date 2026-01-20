resource "azurerm_policy_set_definition" "security" {
  name                = lower(replace(var.resource_names.security_initiative_name, " ", "-"))
  management_group_id = data.azurerm_management_group.target.id
  policy_type         = "Custom"
  display_name        = var.resource_names.security_initiative_name
  description         = var.resource_names.security_initiative_description
  metadata            = <<METADATA
{
    "category": "security"
}
METADATA

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.enable_key_vault_soft_delete ? [1] : []
    content {
      policy_definition_id = azurerm_policy_definition.enable_key_vault_soft_delete.id
      reference_id         = "enable_key_vault_soft_delete"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_storage_account_soft_delete ? [1] : []
    content {
      policy_definition_id = azurerm_policy_definition.audit_storage_account_soft_delete.id
      reference_id         = "audit_storage_account_soft_delete"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.enable_key_vault_purge_protection ? [1] : []
    content {
      policy_definition_id = azurerm_policy_definition.enable_key_vault_purge_protection.id
      reference_id         = "enable_key_vault_purge_protection"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_that_intergent_traffic_go_to_firewall ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_that_intergent_traffic_go_to_firewall.id
      reference_id         = "audit_that_intergent_traffic_go_to_firewall"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_container_instanse_is_deployd_to_virtual_network ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_container_instanse_is_deployd_to_virtual_network.id
      reference_id         = "audit_container_instanse_is_deployd_to_virtual_network"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.enable_security_center_auto_provisioning_to_log_analytics ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.enable_security_center_auto_provisioning_to_log_analytics.id
      reference_id         = "enable_security_center_auto_provisioning_to_log_analytics"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_storage_account_geo_redundancy ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_storage_account_geo_redundancy.id
      reference_id         = "audit_storage_account_geo_redundancy"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.enable_sql_database_data_encryption ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.enable_sql_database_data_encryption.id
      reference_id         = "enable_sql_database_data_encryption"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_deletion_protection ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_deletion_protection.id
      reference_id         = "audit_key_vault_deletion_protection"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_soft_delete ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_soft_delete.id
      reference_id         = "audit_key_vault_soft_delete"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.enable_storage_account_soft_delete ? [1] : []
    content {
      policy_definition_id = azurerm_policy_definition.enable_storage_account_soft_delete.id
      reference_id         = "enable_storage_account_soft_delete"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.enable_sql_server_advanced_data_security ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.enable_sql_server_advanced_data_security.id
      reference_id         = "enable_sql_server_advanced_data_security"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_blocked_account_read_write_removed_from_resources ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_blocked_account_read_write_removed_from_resources.id
      reference_id         = "audit_blocked_account_read_write_removed_from_resources"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_blocked_account_owner_removed_from_resources ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_blocked_account_owner_removed_from_resources.id
      reference_id         = "audit_blocked_account_owner_removed_from_resources"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_certificate_lifetime_action_trigger ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_certificate_lifetime_action_trigger.id
      reference_id         = "audit_key_vault_certificate_lifetime_action_trigger"
      parameter_values     = <<VALUE
{
    "maximumPercentageLife": {
        "value": ${jsonencode(var.key_vault_certificate_maximumPercentageLife)}
    },
    "minimumDaysBeforeExpiry": {
        "value": ${jsonencode(var.key_vault_certificate_minimumDaysBeforeExpiry)}
    }
}
VALUE
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_certificate_validity_period ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_certificate_validity_period.id
      reference_id         = "audit_key_vault_certificate_validity_period"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_keys_max_validity_period ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_keys_max_validity_period.id
      reference_id         = "audit_key_vault_keys_max_validity_period"
      parameter_values     = <<VALUE
{
    "maximumValidityInDays": {
        "value": ${jsonencode(var.key_vault_key_maximumValidityInDays)}
    }
}
VALUE
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_keys_validity ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_keys_validity.id
      reference_id         = "audit_key_vault_keys_validity"
      parameter_values     = <<VALUE
{
    "minimumDaysBeforeExpiration": {
        "value": ${jsonencode(var.key_vault_key_minimumDaysBeforeExpiration)}
    }
}
VALUE
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_key_vault_secret_validity ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_key_vault_secret_validity.id
      reference_id         = "audit_key_vault_secret_validity"
      parameter_values     = <<VALUE
{
    "minimumDaysBeforeExpiration": {
        "value": ${jsonencode(var.key_vault_secret_minimumDaysBeforeExpiration)}
    }
}
VALUE
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_virtual_machines_backup_enabled ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_virtual_machines_backup_enabled.id
      reference_id         = "audit_virtual_machines_backup_enabled"
    }
  }

  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.allowed_locations ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.allowed_locations.id
      reference_id         = "allowed_locations"
      parameter_values     = <<VALUE
{
    "listOfAllowedLocations": {
        "value": ${jsonencode(var.allowed_locations)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.allowed_locations_rg ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.allowed_locations_rg.id
      reference_id         = "allowed_locations_rg"
      parameter_values     = <<VALUE
{
    "listOfAllowedLocations": {
        "value": ${jsonencode(var.allowed_locations)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.deny_storage_account_sku ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.deny_storage_account_sku.id
      reference_id         = "deny_storage_account_sku"
      parameter_values     = <<VALUE
{
    "listOfAllowedSKUs": {
        "value": ${jsonencode(var.allowed_storage_account_sku)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.deny_virtual_machines_sku ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.deny_virtual_machines_sku.id
      reference_id         = "deny_virtual_machines_sku"
      parameter_values     = <<VALUE
{
    "listOfAllowedSKUs": {
        "value": ${jsonencode(var.allowed_virtual_machine_sku)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.protected_environment_tag != "" && var.enabled_policies.protect_from_deletion ? { protect_from_deletion = true } : {}
    content {
      policy_definition_id = azurerm_policy_definition.protect_from_deletion[0].id
      reference_id         = "protect_from_deletion"
      parameter_values     = <<VALUE
{
    "protected_environment_tag": {
        "value": ${jsonencode(var.protected_environment_tag)}
    }
}
VALUE
    }
  }
}
