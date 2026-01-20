resource "azurerm_policy_set_definition" "public_access" {
  name                = lower(replace(var.resource_names.public_access_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.public_access_initiative_name
  description         = var.resource_names.public_access_initiative_description
  metadata            = <<METADATA
{
    "category": "public_access"
}
METADATA

  dynamic "policy_definition_reference" {
    for_each = var.public_access_audit_deny
    content {
      policy_definition_id = azurerm_policy_definition.public_access_general_audit_deny[policy_definition_reference.value["name"]].id
      reference_id         = policy_definition_reference.value["name"]
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.nic_pip_effect == "Deny" ? { policy_enabled = true } : {}
    content {
      policy_definition_id = data.azurerm_policy_definition.nic.id
      reference_id         = data.azurerm_policy_definition.nic.name
    }
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_access_key_vault_audit_deny.id
    reference_id         = azurerm_policy_definition.public_access_key_vault_audit_deny.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_access_storage_account_audit_deny.id
    reference_id         = azurerm_policy_definition.public_access_storage_account_audit_deny.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_access_aks_audit_deny.id
    reference_id         = azurerm_policy_definition.public_access_aks_audit_deny.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_access_web_app_audit_deny.id
    reference_id         = azurerm_policy_definition.public_access_web_app_audit_deny.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_access_function_app_audit_deny.id
    reference_id         = azurerm_policy_definition.public_access_function_app_audit_deny.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_access_logic_app_audit_deny.id
    reference_id         = azurerm_policy_definition.public_access_logic_app_audit_deny.name
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.key_vault_hsm.id
    reference_id         = data.azurerm_policy_definition.key_vault_hsm.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.key_vault_hsm_effect)}
    }
}
VALUE   
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.event_grid_topic.id
    reference_id         = data.azurerm_policy_definition.event_grid_topic.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.event_grid_topic_effect)}
    }
}
VALUE   
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.function_app_slot.id
    reference_id         = data.azurerm_policy_definition.function_app_slot.name
  }
  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.managed_disk.id
    reference_id         = data.azurerm_policy_definition.managed_disk.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.managed_disk_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.file_sync.id
    reference_id         = data.azurerm_policy_definition.file_sync.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.file_sync_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.signalir.id
    reference_id         = data.azurerm_policy_definition.signalir.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.signalir_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.app_service_environment.id
    reference_id         = data.azurerm_policy_definition.app_service_environment.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.app_service_environment_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.key_vault.id
    reference_id         = data.azurerm_policy_definition.key_vault.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.key_vault_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.machine_learning.id
    reference_id         = data.azurerm_policy_definition.machine_learning.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.machine_learning_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.storage_account.id
    reference_id         = data.azurerm_policy_definition.storage_account.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.storage_account_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.databricks.id
    reference_id         = data.azurerm_policy_definition.databricks.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.databricks_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.postgre_sql.id
    reference_id         = data.azurerm_policy_definition.postgre_sql.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.postgre_sql_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.log_analytics.id
    reference_id         = data.azurerm_policy_definition.log_analytics.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.log_analytics_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.application_insights.id
    reference_id         = data.azurerm_policy_definition.application_insights.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.application_insights_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.app_slot.id
    reference_id         = data.azurerm_policy_definition.app_slot.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.app_slot_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.automation_account.id
    reference_id         = data.azurerm_policy_definition.automation_account.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.automation_account_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.sql_managed_instance.id
    reference_id         = data.azurerm_policy_definition.sql_managed_instance.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.sql_managed_instance_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.virtual_desktop_hostpools.id
    reference_id         = data.azurerm_policy_definition.virtual_desktop_hostpools.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.virtual_desktop_hostpools_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.mysql_flexible_server.id
    reference_id         = data.azurerm_policy_definition.mysql_flexible_server.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.mysql_flexible_server_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.service_bus_namespace.id
    reference_id         = data.azurerm_policy_definition.service_bus_namespace.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.service_bus_namespace_effect)}
    }
}
VALUE   
  }

  policy_definition_reference {
    policy_definition_id = data.azurerm_policy_definition.container_apps_environment.id
    reference_id         = data.azurerm_policy_definition.container_apps_environment.name
    parameter_values     = <<VALUE
{
    "effect": {
        "value": ${jsonencode(var.container_apps_environment_effect)}
    }
}
VALUE   
  }

}
