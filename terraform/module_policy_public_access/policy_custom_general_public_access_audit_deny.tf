resource "azurerm_policy_definition" "public_access_general_audit_deny" {
  for_each            = { for public_access_audit_deny in var.public_access_audit_deny : public_access_audit_deny.name => public_access_audit_deny }
  name                = lower("${replace(var.resource_names.public_access_general_audit_deny_name, " ", "-")}-${each.value.name}-${each.value.effect}")
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "${var.resource_names.public_access_general_audit_deny_name} ${each.value.name} ${each.value.effect}"
  description         = var.resource_names.public_access_general_audit_deny_description
  metadata            = <<METADATA
{
    "category": "public_access"
}
METADATA
  policy_rule         = <<POLICY_RULE
{
  "if": {
    "allOf": [
      {
        "field": "type",
        "equals": "${each.value.resource}"
      },
      {
        "field": "${each.value.resource}/publicNetworkAccess",
        "notEquals": "Disabled"
      }
    ]
  },
  "then": {
    "effect": "${each.value.effect}"
  }
}
POLICY_RULE
}
