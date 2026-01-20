resource "azurerm_policy_definition" "enable_defender_plan_services_on_subscription" {
  name                = lower(replace(var.resource_names.defender_enable_defender_plan_services_on_subscription_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.defender_enable_defender_plan_services_on_subscription_name
  description         = var.resource_names.defender_enable_defender_plan_services_on_subscription_description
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
        "deploymentScope": "Subscription",
        "existenceScope": "Subscription",
        "existenceCondition": {
          "allOf": [
            {
              "field": "Microsoft.Security/pricings/pricingTier",
              "equals": "Standard"
            },
            {
              "field": "type",
              "equals": "Microsoft.Security/pricings"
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
                "pricingTierVirtualMachines": {
                  "value": "[parameters('pricingTierVirtualMachines')]"
                },
                "pricingTierSqlServers": {
                  "value": "[parameters('pricingTierSqlServers')]"
                },
                "pricingTierSqlserverVirtualMachines": {
                  "value": "[parameters('pricingTierSqlserverVirtualMachines')]"
                },
                "pricingTierOpenSourceRelationalDatabases": {
                  "value": "[parameters('pricingTierOpenSourceRelationalDatabases')]"
                },                
                "pricingTierAppServices": {
                  "value": "[parameters('pricingTierAppServices')]"
                },
                "pricingTierStorageAccounts": {
                  "value": "[parameters('pricingTierStorageAccounts')]"
                },
                "pricingTierKeyVaults": {
                  "value": "[parameters('pricingTierKeyVaults')]"
                },
                "pricingTierArm": {
                  "value": "[parameters('pricingTierArm')]"
                },
                "pricingTierContainers": {
                  "value": "[parameters('pricingTierContainers')]"
                },
                "pricingTierCloudPosture": {
                  "value": "[parameters('pricingTierCloudPosture')]"
                },
                "pricingTierApi": {
                  "value": "[parameters('pricingTierApi')]"
                }
            },              
            "template": {
              "$schema": "https://schema.management.azure.com/schemas/2018-05-01/subscriptionDeploymentTemplate.json#",
              "contentVersion": "1.0.0.0",
              "parameters": {
                  "pricingTierVirtualMachines": {
                    "type": "String",
                    "metadata": {
                      "description": "pricingTierVirtualMachines"
                    }
                  },
                  "pricingTierSqlServers": {
                    "type": "String",
                    "metadata": {
                      "description": "pricingTierSqlServers"
                    }
                  },
                  "pricingTierSqlserverVirtualMachines": {
                    "type": "String",
                    "metadata": {
                      "description": "pricingTierSqlserverVirtualMachines"
                    }
                  },
                  "pricingTierOpenSourceRelationalDatabases": {
                    "type": "String",
                    "metadata": {
                      "description": "pricingTierOpenSourceRelationalDatabases"
                    }
                  },
                  "pricingTierAppServices": {
                    "type": "String",
                    "metadata": {
                      "description": "pricingTierAppServices"
                    }
                  },
                  "pricingTierStorageAccounts": {
                    "type": "String",
                    "metadata": {
                      "description": "pricingTierStorageAccounts"
                    }
                  },
                  "pricingTierKeyVaults": {
                    "type": "String",
                    "metadata": {
                      "description": "KeyVaults"
                    }
                  },
                  "pricingTierArm": {
                    "type": "String",
                    "metadata": {
                      "description": "ResourceManager"
                    }
                  },
                  "pricingTierContainers": {
                    "type": "String",
                    "metadata": {
                      "description": "Containers"
                    }
                  },
                  "pricingTierCloudPosture": {
                    "type": "String",
                    "metadata": {
                      "description": "CloudPostureCSPM"
                    }
                  },
                  "pricingTierApi": {
                    "type": "String",
                    "metadata": {
                      "description": "ApiManagement"
                    }
                  }
              },
              "variables": {},
              "resources": [
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "VirtualMachines",
                  "properties": {
                    "pricingTier": "[parameters('pricingTierVirtualMachines')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2024-01-01",
                  "name": "StorageAccounts",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/VirtualMachines')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierStorageAccounts')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "AppServices",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/StorageAccounts')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierAppServices')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "SqlServers",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/AppServices')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierSqlServers')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "SqlServerVirtualMachines",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/SqlServers')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierSqlserverVirtualMachines')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "OpenSourceRelationalDatabases",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/SqlServerVirtualMachines')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierOpenSourceRelationalDatabases')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "KeyVaults",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/OpenSourceRelationalDatabases')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierKeyVaults')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "Arm",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/KeyVaults')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierArm')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "Containers",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/Arm')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierContainers')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2022-03-01",
                  "name": "cloudposture",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/Containers')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierCloudPosture')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2023-01-01",
                  "name": "api",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/CloudPosture')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierApi')]"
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
    "pricingTierVirtualMachines": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierVirtualMachines",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierSqlServers": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierSqlServers",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierSqlserverVirtualMachines": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierSqlserverVirtualMachines",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierOpenSourceRelationalDatabases": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierOpenSourceRelationalDatabases",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierAppServices": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierAppServices",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierStorageAccounts": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierStorageAccounts",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierKeyVaults": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierKeyVaults",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierArm": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierArm",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierContainers": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierContainers",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierCloudPosture": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierCloudPosture",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "pricingTierApi": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierApi",
        "description": ""
      },
      "allowedValues": [
        "Standard",
        "free"
      ],
      "defaultValue": "Standard"
    },
    "effect": {
      "type": "String",
      "defaultValue": "DeployIfNotExists",
      "allowedValues": [
        "DeployIfNotExists",
        "Disabled"
      ],
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      }
    }
  }
PARAMETERS
}
