resource "azurerm_policy_definition" "public_access_storage_account_audit_deny" {
  name                = lower("${replace(var.resource_names.public_access_storage_account_audit_deny_name, " ", "-")}-${var.storage_account_effect}")
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "${var.resource_names.public_access_storage_account_audit_deny_name} ${var.storage_account_effect}"
  description         = var.resource_names.public_access_storage_account_audit_deny_description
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
        "equals": "Microsoft.Storage/storageAccounts"
      },
      {
        "field": "Microsoft.Storage/storageAccounts/networkAcls.defaultAction",
        "notequals": "Deny"
      }
    ]
  },
  "then": {
    "effect": "${var.storage_account_effect}"
  }
}
POLICY_RULE
}
