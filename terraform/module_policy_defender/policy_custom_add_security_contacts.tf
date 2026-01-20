resource "azurerm_policy_definition" "add_defender_security_contact" {
  name                = lower(replace(var.resource_names.security_add_defender_security_contact_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.security_add_defender_security_contact_name
  description         = var.resource_names.security_add_defender_security_contact_description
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
            "equals": "Microsoft.Resources/subscriptions"
          }
        ]
      },
      "then": {
        "effect": "[parameters('effect')]",
        "details": {
          "deploymentScope": "subscription",
          "existenceScope": "subscription",
          "type": "Microsoft.Security/securityContacts",
          "roleDefinitionIds": [
          "/providers/Microsoft.Authorization/roleDefinitions/fb1c8493-542b-48eb-b624-b4c8fea62acd"
          ],
          "existenceCondition": {
            "allOf": [
              {
                "field": "Microsoft.Security/securityContacts/email",
                "equals": "[parameters ('emailSecurityContact')]"
              },
              {
                "field": "Microsoft.Security/securityContacts/isEnabled",
                "equals": true
              },
              {
                "field": "Microsoft.Security/securityContacts/notificationsSources[*].Alert.minimalSeverity",
                "contains": "[parameters('alertNotificationsLevel')]"
              }
            ]
          },
          "roleDefinitionIds": [
            "/providers/Microsoft.Authorization/roleDefinitions/8e3af657-a8ff-443c-a75c-2fe8c4bcb635"
          ],
          "deployment": {
            "location": "westeurope",
            "properties": {
              "mode": "incremental",
              "parameters": {
                "emailSecurityContact": {
                  "value": "[parameters('emailSecurityContact')]"
                },
                "alertNotificationsLevel": {
                  "value": "[parameters('alertNotificationsLevel')]"
                },
                "notificationsRole": {
                  "value": "[parameters('notificationsRole')]"
                }
              },
              "template": {
                "$schema": "https://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
                "contentVersion": "1.0.0.0",
                "parameters": {
                  "emailSecurityContact": {
                    "type": "string",
                    "metadata": {
                      "description": "Security contacts email address"
                    }
                  },
                  "alertNotificationsLevel": {
                    "type": "string",
                    "metadata": {
                      "description": "Minimal severity level reported"
                    }
                  },
                  "notificationsRole": {
                    "type": "string",
                    "metadata": {
                      "description": "Role that is notified"
                    }
                  }
                },
                "variables": {},
                "resources": [
                  {
                    "type": "Microsoft.Security/securityContacts",
                    "name": "default",
                    "apiVersion": "2023-12-01-preview",
                    "properties": {
                      "emails": "[parameters('emailSecurityContact')]",
                      "isEnabled": true,
                      "notificationsByRole": {
                        "state": "On",
                        "roles": [
                          "[parameters('notificationsRole')]"
                        ]
                      },
                      "notificationsSources": [
                        {
                          "sourceType": "Alert",
                          "minimalSeverity": "[parameters('alertNotificationsLevel')]"
                        }
                      ]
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
    "effect": {
      "type": "String",
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      },
      "allowedValues": [
        "DeployIfNotExists",
        "Disabled"
      ],
      "defaultValue": "DeployIfNotExists"
    },       
    "emailSecurityContact": {
      "type": "String",
      "metadata": {
        "displayName": "emailSecurityContact",
        "description": "email address to send ASC alerts"
      }
    },
    "alertNotificationsLevel": {
      "type": "String",
      "metadata": {
        "displayName": "Alert Notifications level",
        "description": "Set alert notifications lavel"
      },
      "defaultValue": "Medium"
    },
    "notificationsRole": {
      "type": "String",
      "metadata": {
        "displayName": "RBAC role that will be notified",
        "description": "Defines whether to send email notifications from Microsoft Defender for Cloud to persons with specific RBAC roles on the subscription."
      },
      "allowedValues": [
        "",
        "AccountAdmin",
        "Contributor",
        "Owner",
        "ServiceAdmin"
      ],
      "defaultValue": ""
    }
  }
PARAMETERS
}

