resource "azurerm_policy_definition" "enable_key_vault_purge_protection" {
  name                = lower(replace(var.resource_names.security_enable_key_vault_purge_protection_name, " ", "-"))
  management_group_id = data.azurerm_management_group.target.id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.security_enable_key_vault_purge_protection_name
  description         = var.resource_names.security_enable_key_vault_purge_protection_description
  metadata            = <<METADATA
    {
    "category": "security"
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
          "not": {
            "field": "Microsoft.KeyVault/vaults/createMode",
            "equals": "recover"
          }
        },
        {
          "anyOf": [
            {
              "field": "Microsoft.KeyVault/vaults/enableSoftDelete",
              "exists": "false"
            },
            {
              "field": "Microsoft.KeyVault/vaults/enablePurgeProtection",
              "exists": "false"
            }
          ]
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
            "field": "Microsoft.KeyVault/vaults/enableSoftDelete",
            "value": true
          },
          {
            "operation": "add",
            "field": "Microsoft.KeyVault/vaults/enablePurgeProtection",
            "value": true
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
    }     
  }
PARAMETERS
}

