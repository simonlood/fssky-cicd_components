output "assignment_cis2" {
  value       = azurerm_management_group_policy_assignment.cis2
  description = "The policy assignment for cis2"
}

output "assignment_asb" {
  value       = azurerm_management_group_policy_assignment.asb
  description = "The policy assignment for Azure Security Benchmark"
}
