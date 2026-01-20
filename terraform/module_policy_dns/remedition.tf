resource "azurerm_management_group_policy_remediation" "remediate" {
  for_each                       = { for zone in var.private_dns_zones : zone.reference_id => zone }
  name                           = "${lower(replace(var.resource_names.dns_assignment_name, " ", "-"))}-${lower(each.value.reference_id)}-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.dns.id
  policy_definition_reference_id = each.value.reference_id
}

resource "azurerm_management_group_policy_remediation" "remediate_site_slot" {
  name                           = "${lower(replace(var.resource_names.dns_assignment_name, " ", "-"))}-site-slot-remediation"
  management_group_id            = var.management_group_id
  policy_assignment_id           = azurerm_management_group_policy_assignment.dns.id
  policy_definition_reference_id = azurerm_policy_definition.site_slot_dns.id
}
