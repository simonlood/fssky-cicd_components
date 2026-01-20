resource "azurerm_monitor_scheduled_query_rules_alert" "funcapp_failere_logicapp" {
  count               = var.enabled_log_analytics_monitorings.function_app ? 1 : 0
  name                = "alertrule_functionapp_failure"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  description         = "Alert when Function App fails with error code higher than 400"
  enabled             = true
  query               = <<-QUERY
  AppRequests
  | where Success == "true"
  | where toint(ResultCode) > 400
  QUERY

  severity    = 3
  frequency   = 15
  time_window = 15
  trigger {
    operator  = "GreaterThan"
    threshold = 0
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
}
