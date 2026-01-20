resource "azurerm_policy_set_definition" "cost_governance" {
  name                = lower(replace(var.resource_names.cost_governance_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.cost_governance_initiative_name
  description         = var.resource_names.cost_governance_initiative_description
  metadata            = <<METADATA
{
    "category": "cost_governance"
}
METADATA
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.public_ip.id
    reference_id         = azurerm_policy_definition.public_ip.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.ahub.id
    reference_id         = azurerm_policy_definition.ahub.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.plan.id
    reference_id         = azurerm_policy_definition.plan.name
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.disk.id
    reference_id         = azurerm_policy_definition.disk.name
  }
}
