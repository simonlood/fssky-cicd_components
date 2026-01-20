resource "azurerm_policy_definition" "protect_from_deletion" {
  count               = var.protected_environment_tag != "" ? 1 : 0
  name                = lower(replace(var.resource_names.security_protect_from_deletion_name, " ", "-"))
  management_group_id = data.azurerm_management_group.target.id
  policy_type         = "Custom"
  mode                = "Indexed"
  display_name        = var.resource_names.security_protect_from_deletion_name
  description         = var.resource_names.security_protect_from_deletion_description
  metadata            = <<METADATA
    {
    "category": "security"
    }
METADATA
  policy_rule         = <<POLICY_RULE
  {
    "if": {
      "anyOf": [
        {
          "field": "tags.environment",
          "equals": "[parameters('protected_environment_tag')]"
        }
      ]
    },
    "then": {
      "effect": "DenyAction",
      "details": {
        "actionNames": [ "delete" ],
        "cascadeBehaviors": { "resourceGroup": "deny" }
      }
    }
  }
POLICY_RULE

  parameters = <<PARAMETERS
  {
    "protected_environment_tag": {
      "type": "String",
      "metadata": {
        "displayName": "Protected tag name",
        "description": "tag to protect resource from deletion"
      },
      "defaultValue": ""
    }     
  }
PARAMETERS
}
