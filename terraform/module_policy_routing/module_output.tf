output "policy_set_id" {
  value = azurerm_policy_set_definition.routing.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.routing
  description = "The policy assignment for routing"
}
