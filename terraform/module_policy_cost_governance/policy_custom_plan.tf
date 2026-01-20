resource "azurerm_policy_definition" "plan" {
  name                = lower(replace(var.resource_names.cost_governance_plan_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.cost_governance_plan_name
  description         = var.resource_names.cost_governance_plan_description
  metadata            = <<METADATA
{
    "category": "cost_governance"
}
METADATA
  policy_rule         = <<POLICY_RULE
{
  "if": {
    "allOf": [
      {
        "field": "type",
        "equals": "Microsoft.Web/serverfarms"
      },
      {
        "field": "Microsoft.Web/serverFarms/sku.tier",
        "notEquals": "Free"
      },
      {
        "field": "Microsoft.Web/serverFarms/numberOfSites",
        "equals": 0
      }
    ]
  },
  "then": {
    "effect": "[parameters('effect')]"
  }
}
POLICY_RULE
  parameters          = <<VALUE
{
    "effect": {
      "type": "string",
      "defaultValue": "Audit",
      "allowedValues": [
        "Audit",
        "Disabled"
      ],
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      }
    }
}
VALUE
}
