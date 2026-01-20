resource "azurerm_policy_definition" "general_dns" {
  name                = lower(replace(var.resource_names.dns_general_dns_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.dns_general_dns_name
  description         = var.resource_names.dns_general_dns_description
  metadata            = <<METADATA
{
    "category": "dns"
}
METADATA
  policy_rule         = <<POLICY_RULE
{
    "if": {
        "allOf": [
            {
                "field": "type",
                "equals": "Microsoft.Network/privateEndpoints"
            },
            {
                "count": {
                    "field": "Microsoft.Network/privateEndpoints/privateLinkServiceConnections[*]",
                    "where": {
                        "allOf": [
                            {
                                "field": "Microsoft.Network/privateEndpoints/privateLinkServiceConnections[*].privateLinkServiceId",
                                "contains": "[parameters('resource_id_contains')]"
                            },
                            {
                                "field": "Microsoft.Network/privateEndpoints/privateLinkServiceConnections[*].groupIds[*]",
                                "equals": "[parameters('sub_resource')]"
                            }
                        ]
                    }
                },
                "greaterOrEquals": 1
            }
        ]
    },
    "then": {
        "effect": "deployIfNotExists",
        "details": {
            "type": "Microsoft.Network/privateEndpoints/privateDnsZoneGroups",
            "roleDefinitionIds": [
                "/providers/Microsoft.Authorization/roleDefinitions/b24988ac-6180-42a0-ab88-20f7382dd24c"
            ],
            "deployment": {
                "properties": {
                    "mode": "incremental",
                    "template": {
                        "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
                        "contentVersion": "1.0.0.0",
                        "parameters": {
                            "private_dns_zone_id": {
                                "type": "string"
                            },
                            "privateEndpointName": {
                                "type": "string"
                            },
                            "location": {
                                "type": "string"
                            }
                        },
                        "resources": [
                            {
                                "name": "[concat(parameters('privateEndpointName'), '/deployedByPolicy')]",
                                "type": "Microsoft.Network/privateEndpoints/privateDnsZoneGroups",
                                "apiVersion": "2020-03-01",
                                "location": "[parameters('location')]",
                                "properties": {
                                    "privateDnsZoneConfigs": [
                                        {
                                            "name": "centralized_private_dns_zone",
                                            "properties": {
                                                "privateDnsZoneId": "[parameters('private_dns_zone_id')]"
                                            }
                                        }
                                    ]
                                }
                            }
                        ]
                    },
                    "parameters": {
                        "private_dns_zone_id": {
                            "value": "[parameters('private_dns_zone_id')]"
                        },
                        "privateEndpointName": {
                            "value": "[field('name')]"
                        },
                        "location": {
                            "value": "[field('location')]"
                        }
                    }
                }
            }
        }
    }
}
POLICY_RULE
  parameters          = <<VALUE
{
    "private_dns_zone_id": {
        "type": "String",
        "value": "[parameters('private_dns_zone_id')]"
    },
    "resource_id_contains": {
        "type": "String",
        "value": "[parameters('resource_id_contains')]"
    },
    "sub_resource": {
        "type": "String",
        "value": "[parameters('sub_resource')]"
    }
}
VALUE
}
