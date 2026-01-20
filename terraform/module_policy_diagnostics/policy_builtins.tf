data "azurerm_policy_definition" "diagnostics" {
  for_each     = { for policy in var.builtin_configs : policy.name => policy }
  display_name = each.value.name
}
