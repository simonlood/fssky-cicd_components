resource "azurerm_policy_definition" "public_access_key_vault_audit_deny" {
  name                = lower("${replace(var.resource_names.public_access_key_vault_audit_deny_name, " ", "-")}-${var.key_vault_effect}")
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "${var.resource_names.public_access_key_vault_audit_deny_name} ${var.key_vault_effect}"
  description         = var.resource_names.public_access_key_vault_audit_deny_description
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
        "equals": "Microsoft.KeyVault/vaults"
      },
      {
        "field": "Microsoft.KeyVault/vaults/networkAcls.defaultAction",
        "notequals": "Deny"
      }
    ]
  },
  "then": {
    "effect": "${var.key_vault_effect}"
  }
}
POLICY_RULE
}
