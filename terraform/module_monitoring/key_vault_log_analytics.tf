resource "azurerm_monitor_scheduled_query_rules_alert" "alertrule_key_vault_usege" {
  count               = var.enabled_log_analytics_monitorings.key_vault_usege ? 1 : 0
  name                = "tf_alertrule_key_vault_usege"
  description         = "Trigger alert when key vault is accessed by user"
  location            = var.resource_location
  resource_group_name = var.resource_group_name
  data_source_id      = var.log_analytics_workspace_id
  enabled             = true
  query               = "AzureDiagnostics \n| where ResourceType contains \"VAULTS\" \n| where identity_claim_http_schemas_xmlsoap_org_ws_2005_05_identity_claims_name_s contains \"@\""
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
