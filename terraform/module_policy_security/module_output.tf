output "policy_set_id" {
  value = azurerm_policy_set_definition.security.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.security
  description = "The policy assignment for security"
}
