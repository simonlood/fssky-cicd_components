resource "azurerm_management_group_policy_remediation" "cis2" {
  name                 = "${lower(replace(var.resource_names.cis2_assignment_name, " ", "-"))}-remediation"
  management_group_id  = var.management_group_id
  policy_assignment_id = azurerm_management_group_policy_assignment.cis2.id
}

resource "azurerm_management_group_policy_remediation" "asb" {
  name                 = "${lower(replace(var.resource_names.asb_assignment_name, " ", "-"))}-remediation"
  management_group_id  = var.management_group_id
  policy_assignment_id = azurerm_management_group_policy_assignment.asb.id
}
