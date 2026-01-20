resource "azurerm_policy_definition" "public_access_aks_audit_deny" {
  name                = lower("${replace(var.resource_names.public_access_aks_audit_deny_name, " ", "-")}-${var.aks_effect}")
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = "${var.resource_names.public_access_aks_audit_deny_name} ${var.aks_effect}"
  description         = var.resource_names.public_access_aks_audit_deny_description
  metadata            = <<METADATA
{
    "category": "public_access"
}
METADATA
  policy_rule         = <<POLICY_RULE
{
  "if": {
    "allOf": [
      {
        "field": "type",
        "equals": "Microsoft.ContainerService/managedClusters"
      },
      {
        "field": "Microsoft.ContainerService/managedClusters/apiServerAccessProfile.enablePrivateCluster",
        "notequals": "true"
      }
    ]
  },
  "then": {
    "effect": "${var.aks_effect}"
  }
}
POLICY_RULE
}
