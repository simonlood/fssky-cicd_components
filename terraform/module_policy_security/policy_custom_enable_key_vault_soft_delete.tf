resource "azurerm_policy_definition" "enable_key_vault_soft_delete" {
  name                = lower(replace(var.resource_names.security_enable_key_vault_soft_delete_name, " ", "-"))
  management_group_id = data.azurerm_management_group.target.id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.security_enable_key_vault_soft_delete_name
  description         = var.resource_names.security_enable_key_vault_soft_delete_description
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
          "allOf": [
            {
              "field": "type",
              "equals": "Microsoft.KeyVault/vaults"
            },
            {
              "field": "Microsoft.KeyVault/vaults/enableSoftDelete",
              "notEquals": true
            }
          ]
        }
      ]
    },
    "then": {
      "effect": "[parameters('effect')]",
      "details": [
        {
          "field": "Microsoft.KeyVault/vaults/enableSoftDelete",
          "value": true
        }
      ]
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
        "Append",
        "Disabled"
      ],
      "defaultValue": "Append"
    }     
  }
PARAMETERS
}
