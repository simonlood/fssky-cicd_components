resource "azurerm_management_group_policy_remediation" "add_defender_security_contact" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(azurerm_policy_definition.add_defender_security_contact.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = azurerm_policy_definition.add_defender_security_contact.name
}

resource "azurerm_management_group_policy_remediation" "enable_defender_plan_services_on_subscription" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(azurerm_policy_definition.enable_defender_plan_services_on_subscription.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = azurerm_policy_definition.enable_defender_plan_services_on_subscription.name
}

resource "azurerm_management_group_policy_remediation" "enable_defender_for_services" {
  for_each                       = var.services
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(each.key)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = lower(each.key)
}

resource "azurerm_management_group_policy_remediation" "audit_security_center_standard_deployment" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.audit_security_center_standard_deployment.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.audit_security_center_standard_deployment.name
}

resource "azurerm_management_group_policy_remediation" "enable_defender_for_sql_server" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.enable_defender_for_sql_server.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.enable_defender_for_sql_server.name
}

resource "azurerm_management_group_policy_remediation" "enable_defender_for_classic_storage_account" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.enable_defender_for_classic_storage_account.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.enable_defender_for_classic_storage_account.name
}

resource "azurerm_management_group_policy_remediation" "enable_defender_log_export_to_log_analytics" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.enable_defender_log_export_to_log_analytics.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.enable_defender_log_export_to_log_analytics.name
}


resource "azurerm_management_group_policy_remediation" "configure_cspm_plan" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.configure_cspm_plan.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.configure_cspm_plan.name
}

resource "azurerm_management_group_policy_remediation" "configure_microsoft_defender_for_servers_plan" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.configure_microsoft_defender_for_servers_plan.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.configure_microsoft_defender_for_servers_plan.name
}

resource "azurerm_management_group_policy_remediation" "configure_microsoft_defender_for_key_vault_plan" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.configure_microsoft_defender_for_key_vault_plan.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.configure_microsoft_defender_for_key_vault_plan.name
}

resource "azurerm_management_group_policy_remediation" "configure_microsoft_defender_for_resource_manager_plan" {
  name                           = "${lower(replace(var.resource_names.defender_assignment_name, " ", "-"))}-${lower(data.azurerm_policy_definition.configure_microsoft_defender_for_resource_manager_plan.name)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assignment.id
  policy_definition_reference_id = data.azurerm_policy_definition.configure_microsoft_defender_for_resource_manager_plan.name
}


