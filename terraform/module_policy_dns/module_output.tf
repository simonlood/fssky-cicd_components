output "policy_set_id" {
  value = azurerm_policy_set_definition.dns.id
}

output "assignment" {
  value       = azurerm_management_group_policy_assignment.dns
  description = "The policy assignment for dns"
}
