resource "azurerm_management_group_policy_assignment" "cost_governance" {
  name                 = lower(replace(var.resource_names.cost_governance_assignment_name, " ", "-"))
  display_name         = var.resource_names.cost_governance_assignment_name
  description          = var.resource_names.cost_governance_assignment_description
  location             = var.location
  management_group_id  = var.management_group_id
  policy_definition_id = azurerm_policy_set_definition.cost_governance.id
  identity {
    type         = length(var.managed_identity_id) == 0 ? "SystemAssigned" : "UserAssigned"
    identity_ids = var.managed_identity_id
  }
}
