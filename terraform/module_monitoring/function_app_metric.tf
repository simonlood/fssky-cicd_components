resource "azurerm_monitor_metric_alert" "func_transactions" {
  for_each            = length(var.function_app_ids) == 0 ? { for empty in var.function_app_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_functionapp_${each.key}_BytesReceived"), " ", "_")
  resource_group_name = var.resource_group_name
  scopes              = var.function_app_ids
  description         = "Alert when there is less than expected amount of data coming to Function App"

  frequency   = "PT15M"
  window_size = "PT15M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Web/sites"
    metric_name      = "BytesReceived"
    aggregation      = "Total"
    operator         = "GreaterThan"
    threshold        = 300000
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
