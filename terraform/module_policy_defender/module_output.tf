output "policy_set" {
  value = azurerm_policy_set_definition.set
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.assignment
  description = "The policy assignment for defender"
}
