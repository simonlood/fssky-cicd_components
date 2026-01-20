resource "azurerm_policy_definition" "add_tags_to_resource_group" {
  name                = lower(replace(var.resource_names.tags_rg_tag_policy_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.tags_rg_tag_policy_name
  description         = var.resource_names.tags_rg_tag_policy_description
  metadata            = <<METADATA
    {
    "category": "tags"
    }
METADATA
  policy_rule         = <<POLICY_RULE
    {
      "if": {
        "allOf": [
          {
            "field": "type",
            "equals": "Microsoft.Resources/subscriptions/resourceGroups"
          },
          {
            "field": "name",
            "in": "[parameters('excluded_rgs')]"
          },
          {
            "field": "[concat('tags[', parameters('tag_name'), ']')]",
            "exists": "false"
          }
        ]
      },
      "then": {
        "effect": "[parameters('effect')]",
        "details": {
          "roleDefinitionIds": [
            "/providers/microsoft.authorization/roleDefinitions/b24988ac-6180-42a0-ab88-20f7382dd24c"
          ],
          "operations": [
            {
              "operation": "add",
              "field": "[concat('tags[', parameters('tag_name'), ']')]",
              "value": "[parameters('tag_value')]"
            }
          ]
        }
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
        "Modify",
        "Disabled"
      ],
      "defaultValue": "Modify"
    },       
    "excluded_rgs": {
      "type": "Array",
      "metadata": {
        "description": "List of resource groups to add general tags",
        "displayName": "Resource Groups to check"
      }
    },
    "tag_name": {
      "type": "String",
      "metadata": {
        "displayName": "Tag Name",
        "description": "Name of the tag, such as 'environment'"
      }
    },
    "tag_value": {
      "type": "String",
      "metadata": {
        "displayName": "Tag Value",
        "description": "Value of the tag, such as 'shared'"
      } 
    } 
  }
PARAMETERS
}

