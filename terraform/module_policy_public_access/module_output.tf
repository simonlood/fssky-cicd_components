output "policy_set_id" {
  value = azurerm_policy_set_definition.public_access.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.public_access
  description = "The policy assignment for public access"
}
