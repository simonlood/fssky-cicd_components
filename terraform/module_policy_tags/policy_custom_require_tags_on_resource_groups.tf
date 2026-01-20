resource "azurerm_policy_definition" "required_tags_on_resource_groups" {
  name                = lower(replace(var.resource_names.tags_required_tags_on_resource_groups_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.tags_required_tags_on_resource_groups_name
  description         = var.resource_names.tags_required_tags_on_resource_groups_description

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
        "field": "type",
        "equals": "Microsoft.Resources/subscriptions/resourceGroups"
      },
      {
        "field": "name",
        "notIn": "[parameters('excluded_rgs')]"
      },
      {
        "anyOf": [
          { "field": "tags.owner",           "exists": "false" },
          { "field": "tags.owner",           "equals": "" },
          { "field": "tags.technical-owner", "exists": "false" },
          { "field": "tags.technical-owner", "equals": "" },
          { "field": "tags.env-type",        "exists": "false" },
          { "field": "tags.env-type",        "notIn": ["prod", "test", "dev"] },
          { "field": "tags.criticality",     "exists": "false" },
          { "field": "tags.criticality",     "notIn": ["1-critical", "2-normal", "3-low"] },
          { "field": "tags.sla",             "exists": "false" },
          { "field": "tags.sla",             "notIn": ["8-16/5", "7-18/5", "24/7"] },
          { "field": "tags.documentation",   "exists": "false" },
          { "field": "tags.documentation",   "equals": "" },
          { "field": "tags.deployed-by",     "exists": "false" },
          { "field": "tags.deployed-by",     "equals": "" },
          { "field": "tags.deployment-type", "exists": "false" },
          { "field": "tags.deployment-type", "notIn": ["terraform", "bicep", "portal"] },
          { "field": "tags.app-id",          "exists": "false" },
          { "field": "tags.app-id",          "equals": "" }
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
        "Deny",
        "Disabled"
      ],
      "defaultValue": "Deny"
    },
    "excluded_rgs": {
      "type": "Array",
      "metadata": {
        "description": "List of resource groups to exclude from policy",
        "displayName": "Resource Groups to exclude from policy"
      },
      "defaultValue": ["NetworkWatcherRG"]
    }      
  }
PARAMETERS
}
