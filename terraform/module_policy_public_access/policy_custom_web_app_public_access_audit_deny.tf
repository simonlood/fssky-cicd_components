resource "azurerm_policy_definition" "public_access_web_app_audit_deny" {
  name                = lower("public-access-web-app")
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "public access web app"
  description         = "This policy audit or deny public access to web apps."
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
        "notContains": "functionapp"
      },
      {
        "field": "kind",
        "notContains": "workflowapp"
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
    "effect": "${var.web_app_service_effect}"
  }
}
POLICY_RULE
}
