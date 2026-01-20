resource "azurerm_monitor_scheduled_query_rules_alert" "Logic_app_failed_run_alert" {
  count               = var.enabled_log_analytics_monitorings.Logic_app ? 1 : 0
  name                = "tf_alertrule_la_failed_runs"
  description         = "Trigger alert when Logic App run fails"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  let runs = AzureDiagnostics
      | where Category == "WorkflowRuntime"
      | where OperationName == "Microsoft.Logic/workflows/workflowRunCompleted"
      | where status_s == "Failed"
      | where isempty(tags_cloud1monitoring_s);
  runs
  | join kind=leftouter
      (
      runs
      | where OperationName == "Microsoft.Logic/workflows/workflowActionCompleted"
      | where status_s == "Failed"
      | where isempty(tags_cloud1monitoring_s)
      )
      on resource_runId_s
  | extend RunId=resource_runId_s
  | extend Code=code_s
  | extend StartTime=startTime_t
  | extend LogicAppName=resource_workflowName_s
  | project Name = LogicAppName, Error=coalesce(error_message_s1, error_message_s), Code, RunId, StartTime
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

resource "azurerm_monitor_scheduled_query_rules_alert" "la_multiple_failed_runs" {
  count               = var.enabled_log_analytics_monitorings.Logic_app ? 1 : 0
  name                = "tf_alertrule_la_multiple_failed_runs"
  description         = "Trigger alert when Logic App run fails multiple times"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  let runs = AzureDiagnostics
  | where Category == "WorkflowRuntime"
  | where OperationName == "Microsoft.Logic/workflows/workflowRunCompleted"
  | where status_s == "Failed"
  | where error_code_s != "502"
  | where tags_cloud1monitoring_s matches regex("MIN_[0-9]_FAILURE");
  runs
  | extend Status=status_s
  | extend ActionName=resource_actionName_s
  | extend RunId=resource_runId_s
  | extend Code=code_s
  | extend StartTime=startTime_t
  | extend EndTime=endTime_t
  | extend Duration=iff(isnotempty(EndTime), todouble(EndTime - StartTime) / 10000000, double(null))
  | extend LogicAppName=resource_workflowName_s
  | project Name = LogicAppName, Action = ActionName, Status, Duration, Code, RunId, StartTime, tags_cloud1monitoring_s, min_failure_count = toint(extract("MIN_([0-9])_FAILURE", 1, tags_cloud1monitoring_s))
  | join kind = leftouter (AzureDiagnostics
  | where Category == "WorkflowRuntime"
  | where OperationName == "Microsoft.Logic/workflows/workflowRunCompleted"
  | where status_s == "Failed"
  | where tags_cloud1monitoring_s contains("MIN_2_FAILURE")
  | extend LogicAppName=resource_workflowName_s
  | project Name = LogicAppName
  | summarize count_failure = count(Name) by Name) on Name
  | where coalesce(count_failure,0) > min_failure_count
  QUERY
  severity            = 3
  frequency           = 60
  time_window         = 60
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

resource "azurerm_monitor_scheduled_query_rules_alert" "la_silence_control" {
  count               = var.enabled_log_analytics_monitorings.Logic_app ? 1 : 0
  name                = "tf_alertrule_la_silence"
  description         = "Trigger alert there is no succesful executions in past 24 hours. Logic App Silence contol check."
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  AppTraces
    | where Properties["Category"] == "Host.Triggers.Workflows"
    | where AppRoleName == "kdh-logicappstandard-prod"
    | where Properties["EventId"] == 202
    | where Properties["prop__status"] == "Succeeded"
    | where TimeGenerated >= datetime_add('hour',-24, now())
  QUERY
  severity            = 3
  frequency           = 1440
  time_window         = 1440
  trigger {
    operator  = "Equal"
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
