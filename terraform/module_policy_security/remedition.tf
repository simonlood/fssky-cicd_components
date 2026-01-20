resource "azurerm_management_group_policy_remediation" "remediate" {
  for_each                       = { for key, value in var.enabled_policies : key => value if value == true }
  name                           = "${lower(replace(var.resource_names.routing_assignment_name, " ", "-"))}-${replace(each.key, "_", "-")}-remediation"
  management_group_id            = data.azurerm_management_group.target.id
  policy_assignment_id           = azurerm_management_group_policy_assignment.security.id
  policy_definition_reference_id = each.key
}
