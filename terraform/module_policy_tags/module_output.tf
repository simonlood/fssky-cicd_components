output "policy_set_id" {
  value = azurerm_policy_set_definition.set.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.assingment
  description = "The policy assignment for tags"
}
