resource "azurerm_monitor_scheduled_query_rules_alert_v2" "Data_Factory_Failed_Pipelines" {
  count               = var.enabled_log_analytics_monitorings.data_factory_failed_pipeline ? 1 : 0
  name                = "tf_alertrule_df_failed_pipeline_runs"
  description         = "Trigger alert when Data Factory Pipeline run fails"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  scopes              = [var.log_analytics_workspace_id]
  enabled             = true

  severity             = 3
  evaluation_frequency = "PT15M"
  window_duration      = "PT15M"
  criteria {
    query                   = <<-QUERY
    ADFPipelineRun
    | where Status == "Failed"
    | where PipelineName !in (${var.excluded_pipelines})
    QUERY
    time_aggregation_method = "Count"
    operator                = "GreaterThan"
    threshold               = 0

    dimension {
      name     = "PipelineName"
      operator = "Include"
      values   = ["*"]
    }
  }
  action {
    action_groups = [local.action_group_ids]
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert_v2" "data_factory_queued_pipeline" {
  count               = var.enabled_log_analytics_monitorings.data_factory_queued_pipeline ? 1 : 0
  name                = "tf_alertrule_df_queued_pipeline_runs"
  description         = "Trigger alert when Data Factory Pipeline run is queued"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  scopes              = [var.log_analytics_workspace_id]
  enabled             = true

  severity             = 3
  evaluation_frequency = "PT15M"
  window_duration      = "PT15M"
  criteria {
    query                   = <<-QUERY
    ADFPipelineRun
    | where Status contains "Queued"
    | where PipelineName !in (${var.excluded_pipelines})
    QUERY
    time_aggregation_method = "Count"
    operator                = "GreaterThan"
    threshold               = 0

    dimension {
      name     = "PipelineName"
      operator = "Include"
      values   = ["*"]
    }  
  }
  action {
    action_groups = [local.action_group_ids]
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert_v2" "data_factory_timeout_pipeline" {
  count               = var.enabled_log_analytics_monitorings.data_factory_timeout_pipeline ? 1 : 0
  name                = "tf_alertrule_df_timeout_pipeline_runs"
  description         = "Trigger alert when Data Factory Pipeline run takes too long"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  scopes      = [var.log_analytics_workspace_id]
  enabled             = true

  severity            = 3
  evaluation_frequency           = "PT15M"
  window_duration         = "PT15M"
  criteria {
      query               = <<-QUERY
  let Taulu1 = ADFPipelineRun
  | where Status == "InProgress"
  | where PipelineName !in (${var.excluded_pipelines})
  | project OperationName, CorrelationId, Start, End, Status;
  let Taulu2 = ADFPipelineRun
  | where Status in ("Failed", "Succeeded")
  | project OperationName, CorrelationId, Start, End, Status;
  Taulu1
  | join kind=leftanti (Taulu2) on CorrelationId
  | where datetime_diff('hour', now(), Start) > 24
  | project CorrelationId, OperationName, Start, Status, datetime_diff('Minute', now(), Start)
QUERY
time_aggregation_method = "Count"
    operator  = "GreaterThan"
    threshold = 0

    dimension {
      name     = "OperationName"
      operator = "Include"
      values   = ["*"]
    }
  }
  action {
    action_groups           = [local.action_group_ids]
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
