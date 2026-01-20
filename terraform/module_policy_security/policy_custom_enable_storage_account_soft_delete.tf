resource "azurerm_policy_definition" "enable_storage_account_soft_delete" {
  name                = lower(replace(var.resource_names.security_enable_storage_account_soft_delete_name, " ", "-"))
  management_group_id = data.azurerm_management_group.target.id
  policy_type         = "Custom"
  mode                = "Indexed"
  display_name        = var.resource_names.security_enable_storage_account_soft_delete_name
  description         = var.resource_names.security_enable_storage_account_soft_delete_description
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
                "equals": "Microsoft.Storage/storageAccounts"
            },
            {
                "field": "kind",
                "in": [
                    "Storage",
                    "StorageV2",
                    "BlobStorage",
                    "BlockBlobStorage"
                ]
            }
        ]
    },
    "then": {
        "effect": "[parameters('effect')]",
        "details": {
            "type": "Microsoft.Storage/storageAccounts/blobServices",
            "existenceCondition": {
                "field": "Microsoft.Storage/storageAccounts/blobServices/default.deleteRetentionPolicy.enabled",
                "equals": true
            },
            "roleDefinitionIds": [
                "/providers/Microsoft.Authorization/roleDefinitions/b24988ac-6180-42a0-ab88-20f7382dd24c"
            ],
            "deployment": {
                "properties": {
                    "mode": "incremental",
                    "template": {
                        "$schema": "http://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
                        "contentVersion": "1.0.0.0",
                        "parameters": {
                            "storageAccountName": {
                                "type": "string"
                            },
                            "retentionInDays": {
                                "type": "int"
                            }
                        },
                        "variables": {},
                        "resources": [
                            {
                                "name": "[concat(parameters('storageAccountName'), '/default')]",
                                "type": "Microsoft.Storage/storageAccounts/blobServices",
                                "apiVersion": "2019-06-01",
                                "properties": {
                                    "deleteRetentionPolicy": {
                                        "enabled": true,
                                        "days": "[parameters('retentionInDays')]"
                                    }
                                }
                            }
                        ],
                        "outputs": {}
                    },
                    "parameters": {
                        "storageAccountName": {
                            "value": "[field('name')]"
                        },
                        "retentionInDays": {
                            "value": "[parameters('retentionInDays')]"
                        }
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
        "retentionInDays": {
            "type": "Integer",
            "minValue": 1,
            "maxValue": 365,
            "defaultValue": 7,
            "metadata": {
                "displayName": "Retention in days",
                "description": "This defines how long the deleted object should be retained for. Allowed values are 1 to 365."
            }
        }
    }
  PARAMETERS
}

