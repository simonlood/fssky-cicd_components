output "policy_set_id" {
  value = azurerm_policy_set_definition.cost_governance.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.cost_governance
  description = "The policy assignment for cost_governance"
}
