resource "azurerm_management_group_policy_assignment" "security" {
  name                 = lower(replace(var.resource_names.security_assignment_name, " ", "-"))
  display_name         = var.resource_names.security_assignment_name
  description          = var.resource_names.security_assignment_description
  location             = var.location
  management_group_id  = data.azurerm_management_group.target.id
  policy_definition_id = azurerm_policy_set_definition.security.id
  identity {
    type         = length(var.managed_identity_id) == 0 ? "SystemAssigned" : "UserAssigned"
    identity_ids = var.managed_identity_id
  }
}
