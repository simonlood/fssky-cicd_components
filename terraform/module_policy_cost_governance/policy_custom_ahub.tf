resource "azurerm_policy_definition" "ahub" {
  name                = lower(replace(var.resource_names.cost_governance_ahub_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.cost_governance_ahub_name
  description         = var.resource_names.cost_governance_ahub_description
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
            "in": [
              "Microsoft.Compute/virtualMachines",
              "Microsoft.Compute/virtualMachineScaleSets"
            ]
          },
          {
            "field": "Microsoft.Compute/imagePublisher",
            "equals": "MicrosoftWindowsServer"
          },
          {
            "field": "Microsoft.Compute/imageOffer",
            "equals": "WindowsServer"
          },
          {
            "anyOf": [
              {
                "field": "Microsoft.Compute/imageSKU",
                "like": "2008-R2-SP1*"
              },
              {
                "field": "Microsoft.Compute/imageSKU",
                "like": "2012-*"
              },
              {
                "field": "Microsoft.Compute/imageSKU",
                "like": "2016-*"
              },
              {
                "field": "Microsoft.Compute/imageSKU",
                "like": "2019-*"
              },
              {
                "field": "Microsoft.Compute/imageSKU",
                "like": "2022-*"
              }
            ]
          },
          {
            "field": "Microsoft.Compute/licenseType",
            "notEquals": "Windows_Server"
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
