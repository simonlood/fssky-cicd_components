resource "azurerm_monitor_scheduled_query_rules_alert" "storage_account_sas_usage" {
  count               = var.enabled_log_analytics_monitorings.storage_account_sas_usage ? 1 : 0
  name                = "tf_alertrule_sa_sas_usage"
  description         = "Trigger alert when SAS token is used"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
  StorageBlobLogs
  | where AuthenticationType contains "SAS"
  | where AuthenticationType !contains "DelegationSAS"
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
  lifecycle {
    ignore_changes = [tags]
  }
}
