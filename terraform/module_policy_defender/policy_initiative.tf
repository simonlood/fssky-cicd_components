resource "azurerm_policy_set_definition" "set" {
  name                = lower(replace(var.resource_names.defender_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.defender_initiative_name
  description         = var.resource_names.defender_initiative_description
  metadata            = <<METADATA
{
    "category": "security"
}
METADATA
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.add_defender_security_contact.id
    reference_id         = azurerm_policy_definition.add_defender_security_contact.name
    parameter_values     = <<VALUE
{
    "emailSecurityContact": {
        "value": ${jsonencode(var.security_contact.email)}
    },
    "alertNotificationsLevel": {
        "value": ${jsonencode(var.security_contact.notifications_level)}
    },
    "notificationsRole": {
        "value": ${jsonencode(var.security_contact.notifications_role)}
    }
}
VALUE
  }
  dynamic "policy_definition_reference" {
    for_each = { for key, value in var.services : key => value if value != "Disabled" }
    content {
      policy_definition_id = azurerm_policy_definition.enable_defender_for_services.id
      reference_id         = policy_definition_reference.key
      parameter_values     = <<VALUE
{
    "service": {
        "value": ${jsonencode(policy_definition_reference.key)}
    },
    "pricingTier": {
        "value": ${jsonencode(policy_definition_reference.value)}
    }
}
VALUE
    }
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.audit_security_center_standard_deployment.id
    reference_id         = data.azurerm_policy_definition.audit_security_center_standard_deployment.name
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.enable_defender_for_sql_server.id
    reference_id         = data.azurerm_policy_definition.enable_defender_for_sql_server.name
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.enable_defender_for_classic_storage_account.id
    reference_id         = data.azurerm_policy_definition.enable_defender_for_classic_storage_account.name
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.enable_defender_log_export_to_log_analytics.id
    reference_id         = data.azurerm_policy_definition.enable_defender_log_export_to_log_analytics.name
    parameter_values     = <<VALUE
{
    "resourceGroupName": {
        "value": ${jsonencode(var.resourceGroupName)}
    },
    "resourceGroupLocation": {
        "value": ${jsonencode(var.location)}
    },
    "createResourceGroup": {
        "value": false
    },
    "workspaceResourceId": {
        "value": ${jsonencode(var.workspaceResourceId)}
    }
}
VALUE   
  }
  dynamic "policy_definition_reference" {
    for_each = var.services.CloudPosture == "Standard" ? ["configure"] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.configure_cspm_plan.id
      reference_id         = data.azurerm_policy_definition.configure_cspm_plan.name
      parameter_values     = <<VALUE
{
    "isSensitiveDataDiscoveryEnabled": {
        "value": ${jsonencode(var.enabled_cspm_configuration.sensitive_data_discovery)}
    },
    "isContainerRegistriesVulnerabilityAssessmentsEnabled": {
        "value": ${jsonencode(var.enabled_cspm_configuration.container_registries_vulnerability_assessments)}
    },
    "isAgentlessDiscoveryForKubernetesEnabled": {
        "value": ${jsonencode(var.enabled_cspm_configuration.agentless_discovery_for_kubernetes)}
    },
    "isAgentlessVmScanningEnabled": {
        "value": ${jsonencode(var.enabled_cspm_configuration.agentless_vm_scanning)}
    },
    "isEntraPermissionsManagementEnabled": {
        "value": ${jsonencode(var.enabled_cspm_configuration.entra_permissions_management)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.services.VirtualMachines == "Standard" ? ["configure"] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.configure_microsoft_defender_for_servers_plan.id
      reference_id         = data.azurerm_policy_definition.configure_microsoft_defender_for_servers_plan.name
      parameter_values     = <<VALUE
{
    "subPlan": {
        "value": ${jsonencode(var.enabled_server_plan_configuration.subPlan)}
    },
    "isAgentlessVmScanningEnabled": {
        "value": ${jsonencode(var.enabled_server_plan_configuration.isAgentlessVmScanningEnabled)}
    },
    "isMdeDesignatedSubscriptionEnabled": {
        "value": ${jsonencode(var.enabled_server_plan_configuration.isMdeDesignatedSubscriptionEnabled)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.services.KeyVaults == "Standard" ? ["configure"] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.configure_microsoft_defender_for_key_vault_plan.id
      reference_id         = data.azurerm_policy_definition.configure_microsoft_defender_for_key_vault_plan.name
      parameter_values     = <<VALUE
{
    "subPlan": {
        "value": ${jsonencode(var.enabled_key_vault_plan_configuration.subPlan)}
    }
}
VALUE
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.services.Arm == "Standard" ? ["configure"] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.configure_microsoft_defender_for_resource_manager_plan.id
      reference_id         = data.azurerm_policy_definition.configure_microsoft_defender_for_resource_manager_plan.name
      parameter_values     = <<VALUE
{
    "subPlan": {
        "value": ${jsonencode(var.enabled_resource_manager_plan_configuration.subPlan)}
    }
}
VALUE
    }
  }
}
