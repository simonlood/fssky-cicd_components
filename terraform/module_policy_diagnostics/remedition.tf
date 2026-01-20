resource "azurerm_management_group_policy_remediation" "remediate" {
  for_each                       = { for policy in var.configs : policy.name => policy }
  name                           = each.value.name
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.diagnostics.id
  policy_definition_reference_id = each.value.name
}
resource "azurerm_management_group_policy_remediation" "remediate_builtin" {
  for_each                       = { for policy in var.builtin_configs : policy.name => policy }
  name                           = data.azurerm_policy_definition.diagnostics[each.value.name].name
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.diagnostics.id
  policy_definition_reference_id = data.azurerm_policy_definition.diagnostics[each.value.name].name
}
