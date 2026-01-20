resource "azurerm_monitor_scheduled_query_rules_alert" "sqldb_highcpu" {
  count               = var.enabled_log_analytics_monitorings.sqldb_highcpu ? 1 : 0
  name                = "tf_alertrule_sqldb_highcpu"
  description         = "Alert when SQL CPU usage is greater than 90 %"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  AzureMetrics
  | where ResourceProvider contains "MICROSOFT.SQL"
  | where MetricName contains "cpu_percent"
  | summarize AggregatedValue=toint (avg(Average)) by Resource, ResourceGroup, bin(TimeGenerated, 15min)
  QUERY
  severity            = 3
  frequency           = 15
  time_window         = 15
  trigger {
    operator  = "GreaterThan"
    threshold = 0
    metric_trigger {
      metric_trigger_type = "Consecutive"
      metric_column       = "Resource"
      operator            = "GreaterThan"
      threshold           = 90
    }
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert" "alertrule_sqldb_highmem" {
  count               = var.enabled_log_analytics_monitorings.sqldb_highmem ? 1 : 0
  name                = "tf_alertrule_sqldb__highmem"
  description         = "Alert when SQL Memory usage is greater than 90 %"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  AzureMetrics
  | where ResourceProvider contains "MICROSOFT.SQL"
  | where MetricName contains "memory_usage_percent"
  | summarize AggregatedValue=toint (avg(Average)) by Resource, ResourceGroup, bin(TimeGenerated, 15min)
  QUERY
  severity            = 3
  frequency           = 15
  time_window         = 15
  trigger {
    operator  = "GreaterThan"
    threshold = 0
    metric_trigger {
      metric_trigger_type = "Consecutive"
      metric_column       = "Resource"
      operator            = "GreaterThan"
      threshold           = 90
    }
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert" "alertrule_sqldb_highdtu" {
  count               = var.enabled_log_analytics_monitorings.sqldb_highdtu ? 1 : 0
  name                = "tf_alertrule_sqldb_highdtu"
  description         = "Alert when SQL DTU usage is greater than 90 %"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  AzureMetrics
  | where ResourceProvider contains "MICROSOFT.SQL"
  | where MetricName contains "dtu_consumption_percent"
  | summarize AggregatedValue=toint (avg(Average)) by Resource, ResourceGroup, bin(TimeGenerated, 15min)
  QUERY
  severity            = 3
  frequency           = 15
  time_window         = 15
  trigger {
    operator  = "GreaterThan"
    threshold = 0
    metric_trigger {
      metric_trigger_type = "Consecutive"
      metric_column       = "Resource"
      operator            = "GreaterThan"
      threshold           = 90
    }
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert" "alertrule_sqldb_highdwu" {
  count               = var.enabled_log_analytics_monitorings.sqldb_highdwu ? 1 : 0
  name                = "tf_alertrule_sqldb_highdwu"
  description         = "Alert when SQL DWU usage is greater than 90 %"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  AzureMetrics
  | where ResourceProvider contains "MICROSOFT.SQL"
  | where MetricName contains "dwu_consumption_percent"
  | summarize AggregatedValue=toint (avg(Average)) by Resource, ResourceGroup, bin(TimeGenerated, 15min)
  QUERY
  severity            = 3
  frequency           = 15
  time_window         = 15
  trigger {
    operator  = "GreaterThan"
    threshold = 0
    metric_trigger {
      metric_trigger_type = "Consecutive"
      metric_column       = "Resource"
      operator            = "GreaterThan"
      threshold           = 90
    }
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
