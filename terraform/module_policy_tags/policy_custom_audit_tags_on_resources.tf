resource "azurerm_policy_definition" "audit_tags_on_resources" {
  name                = lower(replace(var.resource_names.tags_audit_tags_on_resources_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.tags_audit_tags_on_resources_name
  description         = var.resource_names.tags_audit_tags_on_resources_description

  metadata = <<METADATA
    {
    "category": "tags"
    }

METADATA

  policy_rule = <<POLICY_RULE
    {
  "if": {
    "allOf": [
      {
        "anyOf": [
          { "field": "tags.owner", "exists": "false" },
          { "field": "tags.owner", "equals": "" },
          { "field": "tags.technical-owner", "exists": "false" },
          { "field": "tags.technical-owner", "equals": "" },
          { "field": "tags.env-type", "exists": "false" },
          { "field": "tags.env-type", "notIn": ["prod", "test", "dev"] },
          { "field": "tags.criticality", "exists": "false" },
          { "field": "tags.criticality", "notIn": ["1-critical", "2-normal", "3-low"] },
          { "field": "tags.sla", "exists": "false" },
          { "field": "tags.sla", "notIn": ["8-16/5", "7-18/5", "24/7"] },
          { "field": "tags.documentation", "exists": "false" },
          { "field": "tags.documentation", "equals": "" },
          { "field": "tags.deployed-by", "exists": "false" },
          { "field": "tags.deployed-by", "equals": "" },
          { "field": "tags.deployment-type", "exists": "false" },
          { "field": "tags.deployment-type", "notIn": ["terraform", "bicep", "portal"] },
          { "field": "tags.app-id", "exists": "false" },
          { "field": "tags.app-id", "equals": "" }
        ]
      }
    ]
  },
        "then": {
          "effect": "[parameters('effect')]"
        }
  }
POLICY_RULE

  parameters = <<PARAMETERS
  {
    "effect": {
      "type": "String",
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      },
      "allowedValues": [
        "Audit",
        "Disabled"
      ],
      "defaultValue": "Audit"
    }     
  }
PARAMETERS
}
