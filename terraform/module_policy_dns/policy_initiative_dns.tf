resource "azurerm_policy_set_definition" "dns" {
  name                = lower(replace(var.resource_names.dns_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.dns_initiative_name
  description         = var.resource_names.dns_initiative_description
  metadata            = <<METADATA
{
    "category": "dns"
}
METADATA

  dynamic "policy_definition_reference" {
    for_each = var.private_dns_zones #{ for private_dns_zone in var.private_dns_zones : private_dns_zone => private_dns_zone }
    content {
      policy_definition_id = azurerm_policy_definition.general_dns.id
      reference_id         = "${policy_definition_reference.value["reference_id"]}"
      parameter_values     = <<VALUE
{
    "private_dns_zone_id": {
        "value": "/subscriptions/${var.private_dns_zone_subscription_id}/resourceGroups/${var.private_dns_zone_resource_group_name}/providers/Microsoft.Network/privateDnsZones/${policy_definition_reference.value["private_dns_zone"]}"
    },
    "sub_resource": {
        "value": ${jsonencode(policy_definition_reference.value["subresource"])}
    },
    "resource_id_contains": {
        "value": ${jsonencode(policy_definition_reference.value["resource_id_part"])}
    }
}
VALUE
    }
  }

  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.site_slot_dns.id
    reference_id         = azurerm_policy_definition.site_slot_dns.id
    parameter_values     = <<VALUE
{
    "private_dns_zone_id": {
        "value": "/subscriptions/${var.private_dns_zone_subscription_id}/resourceGroups/${var.private_dns_zone_resource_group_name}/providers/Microsoft.Network/privateDnsZones/privatelink.azurewebsites.net"
    }
}
VALUE
  }
}
