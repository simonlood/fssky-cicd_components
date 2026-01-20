resource "azurerm_monitor_scheduled_query_rules_alert" "powerbi_refresh_failed" {
  count               = var.enabled_log_analytics_monitorings.powerbi ? 1 : 0
  name                = "tf_alertrule_powerbi_refresh_failed"
  location            = var.resource_location
  resource_group_name = var.resource_group_name

  data_source_id = var.log_analytics_workspace_id
  description    = "Trigger alert when PowerBi dataset refresh fails"
  enabled        = true
  query          = <<-QUERY
  PowerBI_Logs_CL
  | where status_s == "Failed"
  | project
  Datasetname_s,
  Workspacename_s,
  serviceExceptionJson_s,
  startTime_t,
  endTime_t,
  status_s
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
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert" "powerbi_heartbeat_missing" {
  count               = var.enabled_log_analytics_monitorings.powerbi ? 1 : 0
  name                = "tf_alertrule_powerbi_heartbeat_missing"
  location            = var.resource_location
  resource_group_name = var.resource_group_name

  data_source_id = var.log_analytics_workspace_id
  description    = "Trigger alert when PowerBi dataset refresh fails"
  enabled        = true
  query          = <<-QUERY
  PowerBI_Logs_CL
  QUERY
  severity       = 3
  frequency      = 120
  time_window    = 120
  trigger {
    operator  = "GreaterThan"
    threshold = 0
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

