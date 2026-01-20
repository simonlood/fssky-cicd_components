resource "azurerm_policy_definition" "enable_defender_for_services" {
  name                = lower(replace(var.resource_names.defender_enable_defender_for_services_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.defender_enable_defender_for_services_name
  description         = var.resource_names.defender_enable_defender_for_services_description
  metadata            = <<METADATA
    {
    "category": "defender"
    }
METADATA
  policy_rule         = <<POLICY_RULE
    {
        "if": {
          "field": "type",
          "equals": "Microsoft.Resources/subscriptions"
      },
      "then": {
        "effect": "[parameters('effect')]",
        "details": {
          "type": "Microsoft.Security/pricings",
          "name": "[parameters('service')]",
          "deploymentScope": "Subscription",
          "existenceScope": "Subscription",
          "roleDefinitionIds": [
            "/providers/Microsoft.Authorization/roleDefinitions/8e3af657-a8ff-443c-a75c-2fe8c4bcb635"
          ],
          "existenceCondition": {
            "allOf": [
              {
                "field": "Microsoft.Security/pricings/pricingTier",
                "equals": "[parameters('pricingTier')]"
              }
            ]
          },
          "deployment": {
            "location": "westeurope",
            "properties": {
              "mode": "incremental",
              "parameters": {
                "pricingTier": {
                  "value": "[parameters('pricingTier')]"
                },
                "service": {
                  "value": "[parameters('service')]"
                }
              },
              "template": {
                "$schema": "https://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
                "contentVersion": "1.0.0.0",
                "parameters": {
                  "pricingTier": {
                    "type": "string",
                    "metadata": {
                      "description": "Azure Defender pricing tier"
                    }
                  },
                  "service": {
                    "type": "string",
                    "metadata": {
                      "description": "Target service"
                    }
                  }
                },
                "variables": {},
                "resources": [
                  {
                    "type": "Microsoft.Security/pricings",
                    "apiVersion": "2022-03-01",
                    "name": "[parameters('service')]",
                    "properties": {
                      "pricingTier": "[parameters('pricingTier')]"
                    }
                  }
                ],
                "outputs": {}
              }
            }
          }
        }
      }
    }
POLICY_RULE

  parameters = <<PARAMETERS
  {
    "pricingTier": {
      "type": "string",
      "defaultValue": "Standard",
      "metadata": {
        "displayName": "Azure Defender pricing tier",
        "description": "Azure Defender pricing tier"
      },
      "allowedValues": [
        "Standard",
        "Free"
      ]
    },
    "effect": {
      "type": "string",
      "defaultValue": "DeployIfNotExists",
      "allowedValues": [
        "DeployIfNotExists",
        "Disabled"
      ],
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      }
    },
    "service": {
      "type": "string",
      "metadata": {
        "displayName": "service",
        "description": "Microosft Defender for cloud service name"
      },
      "allowedValues": [
        "VirtualMachines",
        "SqlServers",
        "SqlserverVirtualMachines",
        "OpenSourceRelationalDatabases",
        "AppServices",
        "StorageAccounts",
        "KeyVaults",
        "Arm",
        "Containers",
        "CloudPosture"
      ]
    }
  }
PARAMETERS
}
