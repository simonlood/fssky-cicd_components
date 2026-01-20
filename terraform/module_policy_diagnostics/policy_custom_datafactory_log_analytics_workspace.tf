resource "azurerm_policy_definition" "diagnostics_datafactory_log_analytics_workspace" {
  name                = lower(replace(var.resource_names.diagnostics_datafactory_log_analytics_workspace, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "Indexed"
  display_name        = "Deploy Diagnostic Settings for Data Factory to Log Analytics workspace"
  description         = "Deploys the diagnostic settings for Data Factory to stream to a regional Log Analytics workspace when any Data Factory which is missing these diagnostic settings is created or updated."
  metadata            = <<METADATA
    {
    "category": "diagnostic"
    }
METADATA

  policy_rule = <<POLICY_RULE
  {
      "if": {
        "field": "type",
        "equals": "Microsoft.DataFactory/factories"
      },
      "then": {
        "effect": "[parameters('effect')]",
        "details": {
          "type": "Microsoft.Insights/diagnosticSettings",
          "name": "[parameters('profileName')]",
          "existenceCondition": {
            "allOf": [
              {
                "field": "Microsoft.Insights/diagnosticSettings/logs.enabled",
                "equals": "[parameters('logsEnabled')]"
              },
              {
                "field": "Microsoft.Insights/diagnosticSettings/metrics.enabled",
                "equals": "[parameters('metricsEnabled')]"
              },
              {
                "field": "Microsoft.Insights/diagnosticSettings/workspaceId",
                "equals": "[parameters('logAnalytics')]"
              }
            ]
          },
          "roleDefinitionIds": [
            "/providers/microsoft.authorization/roleDefinitions/b24988ac-6180-42a0-ab88-20f7382dd24c"
          ],
          "deployment": {
            "properties": {
              "mode": "incremental",
              "template": {
                "$schema": "http://schema.management.azure.com/schemas/2015-01-01/deploymentTemplate.json#",
                "contentVersion": "1.0.0.0",
                "parameters": {
                  "resourceName": {
                    "type": "string"
                  },
                  "location": {
                    "type": "string"
                  },
                  "logAnalytics": {
                    "type": "string"
                  },
                  "metricsEnabled": {
                    "type": "string"
                  },
                  "logsEnabled": {
                    "type": "string"
                  },
                  "profileName": {
                    "type": "string"
                  }
                },
                "variables": {},
                "resources": [
                  {
                    "type": "Microsoft.DataFactory/factories/providers/diagnosticSettings",
                    "apiVersion": "2017-05-01-preview",
                    "name": "[concat(parameters('resourceName'), '/', 'Microsoft.Insights/', parameters('profileName'))]",
                    "location": "[parameters('location')]",
                    "dependsOn": [],
                    "properties": {
                      "workspaceId": "[parameters('logAnalytics')]",
                      "metrics": [
                        {
                          "category": "AllMetrics",
                          "enabled": "[parameters('metricsEnabled')]",
                          "retentionPolicy": {
                            "enabled": false,
                            "days": 0
                          },
                          "timeGrain": null
                        }
                      ],
                      "logs": [
                        {
                          "category": "ActivityRuns",
                          "enabled": "[parameters('logsEnabled')]"
                        },
                        {
                          "category": "PipelineRuns",
                          "enabled": "[parameters('logsEnabled')]"
                        },
                        {
                          "category": "TriggerRuns",
                          "enabled": "[parameters('logsEnabled')]"
                        },
                        {
                          "category": "SandboxPipelineRuns",
                          "enabled": "false"
                        },
                        {
                          "category": "SandboxActivityRuns",
                          "enabled": "false"
                        },
                        {
                          "category": "SSISPackageEventMessages",
                          "enabled": "false"
                        },
                        {
                          "category": "SSISPackageExecutableStatistics",
                          "enabled": "false"
                        },
                        {
                          "category": "SSISPackageEventMessageContext",
                          "enabled": "false"
                        },
                        {
                          "category": "SSISPackageExecutionComponentPhases",
                          "enabled": "false"
                        },
                        {
                          "category": "SSISPackageExecutionDataStatistics",
                          "enabled": "false"
                        },
                        {
                          "category": "SSISIntegrationRuntimeLogs",
                          "enabled": "false"
                        },
                        {
                          "category": "AirflowTaskLogs",
                          "enabled": "false"
                        },
                        {
                          "category": "AirflowWorkerLogs",
                          "enabled": "false"
                        },
                        {
                          "category": "AirflowDagProcessingLogs",
                          "enabled": "false"
                        },
                        {
                          "category": "AirflowSchedulerLogs",
                          "enabled": "false"
                        },
                        {
                          "category": "AirflowWebLogs",
                          "enabled": "false"
                        }
                      ]
                    }
                  }
                ],
                "outputs": {}
              },
              "parameters": {
                "location": {
                  "value": "[field('location')]"
                },
                "resourceName": {
                  "value": "[field('name')]"
                },
                "logAnalytics": {
                  "value": "[parameters('logAnalytics')]"
                },
                "metricsEnabled": {
                  "value": "[parameters('metricsEnabled')]"
                },
                "logsEnabled": {
                  "value": "[parameters('logsEnabled')]"
                },
                "profileName": {
                  "value": "[parameters('profileName')]"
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
    "logAnalytics": {
      "type": "String",
      "metadata": {
        "displayName": "Log Analytics workspace",
        "description": "Select Log Analytics workspace from dropdown list. If this workspace is outside of the scope of the assignment you must manually grant 'Log Analytics Contributor' permissions (or similar) to the policy assignment's principal ID.",
        "strongType": "omsWorkspace",
        "assignPermissions": true
      }
    },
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
      "profileName": {
        "type": "String",
        "metadata": {
          "displayName": "Profile name",
          "description": "The diagnostic settings profile name"
        },
        "defaultValue": "setbypolicy_logAnalytics"
      },      
      "metricsEnabled": {
        "type": "String",
        "metadata": {
          "displayName": "Enable metrics",
          "description": "Whether to enable metrics stream to the Log Analytics workspace - True or False"
        },
        "allowedValues": [
          "True",
          "False"
        ],
        "defaultValue": "False"
      },
      "logsEnabled": {
        "type": "String",
        "metadata": {
          "displayName": "Enable logs",
          "description": "Whether to enable logs stream to the Log Analytics workspace - True or False"
        },
        "allowedValues": [
          "True",
          "False"
        ],
        "defaultValue": "True"
      }      
  }
PARAMETERS
}
