resource "azurerm_policy_definition" "enable_defender_services_on_subscription" {
  name                = lower(replace(var.resource_names.defender_enable_defender_services_on_subscription_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.defender_enable_defender_services_on_subscription_name
  description         = var.resource_names.defender_enable_defender_services_on_subscription_description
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
                "equals": "standard"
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
                "pricingTierContainerRegistry": {
                  "value": "[parameters('pricingTierContainerRegistry')]"
                },
                "pricingTierKeyVaults": {
                  "value": "[parameters('pricingTierKeyVaults')]"
                },
                "pricingTierKubernetesService": {
                  "value": "[parameters('pricingTierKubernetesService')]"
                },
                "pricingTierDns": {
                  "value": "[parameters('pricingTierDns')]"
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
                  "pricingTierContainerRegistry": {
                    "type": "String",
                    "metadata": {
                      "description": "ContainerRegistry"
                    }
                  },
                  "pricingTierKeyVaults": {
                    "type": "String",
                    "metadata": {
                      "description": "KeyVaults"
                    }
                  },
                  "pricingTierKubernetesService": {
                    "type": "String",
                    "metadata": {
                      "description": "KubernetesService"
                    }
                  },
                  "pricingTierDns": {
                    "type": "String",
                    "metadata": {
                      "description": "DNS"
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
                  "apiVersion": "2018-06-01",
                  "name": "VirtualMachines",
                  "properties": {
                    "pricingTier": "[parameters('pricingTierVirtualMachines')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
                  "name": "KubernetesService",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/KeyVaults')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierKubernetesService')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2018-06-01",
                  "name": "ContainerRegistry",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/KubernetesService')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierContainerRegistry')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2018-06-01",
                  "name": "Dns",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/ContainerRegistry')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierDns')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2018-06-01",
                  "name": "Arm",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/Dns')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierArm')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2018-06-01",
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
                  "apiVersion": "2018-06-01",
                  "name": "CloudPosture",
                  "dependsOn": [
                    "[concat('Microsoft.Security/pricings/Containers')]"
                  ],
                  "properties": {
                    "pricingTier": "[parameters('pricingTierCloudPosture')]"
                  }
                },
                {
                  "type": "Microsoft.Security/pricings",
                  "apiVersion": "2018-06-01",
                  "name": "Api",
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
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierSqlServers": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierSqlServers",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierSqlserverVirtualMachines": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierSqlserverVirtualMachines",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierOpenSourceRelationalDatabases": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierOpenSourceRelationalDatabases",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierAppServices": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierAppServices",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierStorageAccounts": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierStorageAccounts",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierContainerRegistry": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierContainerRegistry",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierKeyVaults": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierKeyVaults",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierKubernetesService": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierKubernetesService",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierDns": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierDns",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierArm": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierArm",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierContainers": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierContainers",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierCloudPosture": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierCloudPosture",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
    },
    "pricingTierApi": {
      "type": "String",
      "metadata": {
        "displayName": "pricingTierApi",
        "description": ""
      },
      "allowedValues": [
        "standard",
        "free"
      ],
      "defaultValue": "standard"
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
