resource "azurerm_policy_definition" "public_access_function_app_audit_deny" {
  name                = lower("${replace(var.resource_names.public_access_function_app_audit_deny_name, " ", "-")}-${var.function_app_effect}")
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "${var.resource_names.public_access_function_app_audit_deny_name} ${var.function_app_effect}"
  description         = var.resource_names.public_access_function_app_audit_deny_description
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
        "equals": "Microsoft.Web/sites"
      },
      {
        "field": "kind",
        "contains": "functionapp"
      },
      {
        "field": "kind",
        "notContains": "workflowapp"
      },
      {
        "field": "Microsoft.Web/sites/hostNames[*]",
        "notContains": ".appserviceenvironment.net"
      },
      {
        "anyOf": [
          {
            "field": "Microsoft.Web/sites/publicNetworkAccess",
            "exists": "false"
          },
          {
            "field": "Microsoft.Web/sites/publicNetworkAccess",
            "notEquals": "Disabled"
          }
        ]
      }
    ]
  },
  "then": {
    "effect": "${var.function_app_effect}"
  }
}
POLICY_RULE
}
