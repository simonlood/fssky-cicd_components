resource "azurerm_policy_definition" "link_route_table" {
  name                = lower(replace(var.resource_names.routing_link_route_table_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.routing_link_route_table_name
  description         = var.resource_names.routing_link_route_table_description
  metadata            = <<METADATA
{
    "category": "routing"
}
METADATA
  policy_rule         = <<POLICY_RULE
  {
    "if": {
      "allOf": [
        {
          "field": "type",
          "equals": "Microsoft.Network/virtualNetworks/subnets"
        },
        {
          "field": "Microsoft.Network/virtualNetworks/subnets/routeTable",
          "exists": false
        },
        {
          "not": {
              "field": "name",
              "equals": "GatewaySubnet"
          }
        },
        {
          "not": {
              "field": "name",
              "equals": "AzureBastionSubnet"
          }
        },
        {
          "not": {
              "field": "name",
              "equals": "AzureFirewallSubnet"
          }
        }
      ]
    },
    "then": {
      "effect": "Modify",
      "details": {
        "roleDefinitionIds": [
          "/providers/microsoft.authorization/roleDefinitions/b24988ac-6180-42a0-ab88-20f7382dd24c"
        ],
        "operations": [
          {
            "operation": "add",
            "field": "Microsoft.Network/virtualNetworks/subnets/routeTable",
            "value": {
              "id": "[concat(resourceGroup().id, '/providers/Microsoft.Network/routeTables/', resourceGroup().name, '-rt')]"
            }
          }
        ]
      }
    }
  }
POLICY_RULE
}
