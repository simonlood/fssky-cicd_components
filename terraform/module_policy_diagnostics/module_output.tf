output "policy_set_id" {
  value = azurerm_policy_set_definition.diagnostics.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.diagnostics
  description = "The policy assignment for diagnostics"
}
