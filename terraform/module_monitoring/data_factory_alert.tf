resource "azurerm_monitor_scheduled_query_rules_alert" "Data_Factory_Failed_Pipelines" {
  count               = var.enabled_log_analytics_monitorings.data_factory_failed_pipeline ? 1 : 0
  name                = "alertrule_df_failed_pipeline_runs"
  description         = "Trigger alert when Data Factory Pipeline run fails"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  ADFPipelineRun
  | where Status contains "Failed"
  | summarize count() by PipelineName
QUERY
  severity            = 3
  frequency           = 15
  time_window         = 15
  trigger {
    operator  = "GreaterThan"
    threshold = 0
  }
  action {
    action_group           = local.action_group_ids
    custom_webhook_payload = "{ \"alert\":\"#alertrulename\", \"IncludeSearchResults\":true }"
  }
}
