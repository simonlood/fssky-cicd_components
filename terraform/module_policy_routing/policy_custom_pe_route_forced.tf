resource "azurerm_policy_definition" "pe_route_forced" {
  name                = lower(replace(var.resource_names.routing_pe_policy_forced_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.routing_pe_policy_forced_name
  description         = var.resource_names.routing_pe_policy_forced_description
  metadata            = <<METADATA
{
    "category": "routing"
}
METADATA
  policy_rule         = <<POLICY_RULE
{
  "if": {
    "field": "Microsoft.Network/virtualNetworks/subnets[*].privateEndpointNetworkPolicies",
    "notEquals": "Enabled"
  },
  "then": {
    "effect": "modify",
    "details": {
      "roleDefinitionIds": [
        "/providers/Microsoft.Authorization/roleDefinitions/4d97b98b-1d4f-4787-a291-c67834d212e7"
      ],
      "operations": [
        {
          "operation": "addOrReplace",
          "field": "Microsoft.Network/virtualNetworks/subnets[*].privateEndpointNetworkPolicies",
          "value": "Enabled"
        }
      ]
    }
  }
}
POLICY_RULE
}
