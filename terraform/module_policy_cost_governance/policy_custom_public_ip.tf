resource "azurerm_policy_definition" "public_ip" {
  name                = lower(replace(var.resource_names.cost_governance_public_ip_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.cost_governance_public_ip_name
  description         = var.resource_names.cost_governance_public_ip_description
  metadata            = <<METADATA
{
    "category": "cost_governance"
}
METADATA
  policy_rule         = <<POLICY_RULE
{
    "if": {
        "allOf": [
            {
                "field": "type",
                "equals": "microsoft.network/publicIpAddresses"
            },
            {
                "anyOf": [
                    {
                        "field": "Microsoft.Network/publicIPAddresses/natGateway",
                        "exists": false
                    },
                    {
                        "value": "[equals(length(field('Microsoft.Network/publicIPAddresses/natGateway')), 0)]",
                        "equals": true
                    }
                ]
            },
            {
                "anyOf": [
                    {
                        "field": "Microsoft.Network/publicIPAddresses/ipConfiguration",
                        "exists": false
                    },
                    {
                        "value": "[equals(length(field('Microsoft.Network/publicIPAddresses/ipConfiguration')), 0)]",
                        "equals": true
                    }
                ]
            },
            {
                "anyOf": [
                    {
                        "field": "Microsoft.Network/publicIPAddresses/publicIPPrefix",
                        "exists": false
                    },
                    {
                        "value": "[equals(length(field('Microsoft.Network/publicIPAddresses/publicIPPrefix')), 0)]",
                        "equals": true
                    }
                ]
            }
        ]
    },
    "then": {
        "effect": "[parameters('effect')]"
    }
}
POLICY_RULE
  parameters          = <<VALUE
{
    "effect": {
      "type": "string",
      "defaultValue": "Audit",
      "allowedValues": [
        "Audit",
        "Disabled"
      ],
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      }
    }
}
VALUE
}
