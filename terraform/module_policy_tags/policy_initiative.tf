resource "azurerm_policy_set_definition" "set" {
  name                = lower(replace(var.resource_names.tags_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.tags_initiative_name
  description         = var.resource_names.tags_initiative_description
  metadata            = <<METADATA
{
    "category": "tags"
}
METADATA
  dynamic "policy_definition_reference" {
    for_each = var.general_tag
    content {
      policy_definition_id = azurerm_policy_definition.add_tags_to_resource_group.id
      reference_id         = "add-${policy_definition_reference.key}"
      parameter_values     = <<VALUE
{
    "excluded_rgs": {
        "value": ${jsonencode(var.excluded_rgs)}
    },
    "tag_name": {
        "value": ${jsonencode(policy_definition_reference.key)}
    },
    "tag_value": {
        "value": ${jsonencode(policy_definition_reference.value)}
    }
}
VALUE
    }
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.required_tags_on_resource_groups.id
    reference_id         = lower(replace(var.resource_names.tags_required_tags_on_resource_groups_name, " ", "-"))
    parameter_values     = <<VALUE
{
    "excluded_rgs": {
        "value": ${jsonencode(var.excluded_rgs)}
    }
}
VALUE
  }

  # policy_definition_reference {
  #   policy_definition_id = azurerm_policy_definition.data_sensitivity_tags.id
  #   reference_id         = lower(replace(var.resource_names.tags_data_sensitivity_name, " ", "-"))
  # }

  dynamic "policy_definition_reference" {
    for_each = var.general_tag
    content {
      policy_definition_id = data.azurerm_policy_definition.inherit_tags_from_rg.id
      reference_id         = "inherit-${policy_definition_reference.key}"
      parameter_values     = <<VALUE
{
    "tagName": {
        "value": ${jsonencode(policy_definition_reference.key)}
    }
}
VALUE
    }
  }
  policy_definition_reference {
    policy_definition_id = azurerm_policy_definition.audit_tags_on_resources.id
    reference_id         = lower(replace(var.resource_names.tags_audit_tags_on_resources_name, " ", "-"))
  }
}
