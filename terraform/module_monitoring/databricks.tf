resource "azurerm_monitor_scheduled_query_rules_alert" "databricks_new_user" {
  count               = var.enabled_log_analytics_monitorings.databricks_new_user ? 1 : 0
  name                = "tf_alertrule_adb_new_user"
  description         = "Trigger alert when New User login to databricks"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = <<-QUERY
    DatabricksAccounts
    | where ActionName == 'add' and RequestParams !contains 'scim'
    | parse _ResourceId with * "/workspaces/" rid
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
