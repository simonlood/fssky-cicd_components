resource "azurerm_policy_set_definition" "routing" {
  name                = lower(replace(var.resource_names.routing_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.routing_initiative_name
  description         = var.resource_names.routing_initiative_description
  metadata            = <<METADATA
{
    "category": "routing"
}
METADATA
  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.pe_route_forced ? [1] : []
    content {
      policy_definition_id = azurerm_policy_definition.pe_route_forced.id
      reference_id         = "pe_route_forced"
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.link_route_table ? [1] : []
    content {
      policy_definition_id = azurerm_policy_definition.link_route_table.id
      reference_id         = "link_route_table"
    }
  }
  dynamic "policy_definition_reference" {
    for_each = var.enabled_policies.audit_network_watcher_enabled ? [1] : []
    content {
      policy_definition_id = data.azurerm_policy_definition.audit_network_watcher_enabled.id
      reference_id         = "audit_network_watcher_enabled"
    }
  }
}
