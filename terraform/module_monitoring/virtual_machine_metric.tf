resource "azurerm_monitor_metric_alert" "virtual_machine_cpu" {
  for_each            = length(var.virtual_machine_ids) == 0 ? { for empty in var.virtual_machine_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_virtual_machine_${each.key}_cpu"), " ", "_")
  resource_group_name = var.resource_group_name
  scopes              = var.virtual_machine_ids
  description         = "Alert when Virtual Machine CPU usege is high"

  frequency   = "PT1M"
  window_size = "PT1M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
resource "azurerm_monitor_metric_alert" "virtual_machine_availability" {
  for_each            = length(var.virtual_machine_ids) == 0 ? { for empty in var.virtual_machine_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_virtual_machine_${each.key}_availability"), " ", "_")
  resource_group_name = var.resource_group_name
  scopes              = var.virtual_machine_ids
  description         = "Alert when Virtual Machine availability usege is decraded"

  frequency   = "PT1M"
  window_size = "PT1M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "VmAvailabilityMetric"
    aggregation      = "Average"
    operator         = "Equals"
    threshold        = 0
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
