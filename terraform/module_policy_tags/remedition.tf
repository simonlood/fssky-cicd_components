resource "azurerm_management_group_policy_remediation" "inherit_tags" {
  for_each                       = var.general_tag
  name                           = "${lower(replace(var.resource_names.tags_assignment_name, " ", "-"))}-inherit-${each.key}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assingment.id
  policy_definition_reference_id = "inherit-${each.key}"
}

resource "azurerm_management_group_policy_remediation" "add_tags" {
  for_each                       = var.general_tag
  name                           = "${lower(replace(var.resource_names.tags_assignment_name, " ", "-"))}-add-${each.key}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.assingment.id
  policy_definition_reference_id = "add-${each.key}"
}
