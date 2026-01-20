resource "azurerm_policy_set_definition" "diagnostics" {
  name                = lower(replace(var.resource_names.diagnostics_initiative_name, " ", "-"))
  management_group_id = var.management_group_id
  policy_type         = "Custom"
  display_name        = var.resource_names.diagnostics_initiative_name
  description         = var.resource_names.diagnostics_initiative_description
  metadata            = <<METADATA
{
    "category": "diagnostic"
}
METADATA
  dynamic "policy_definition_reference" {
    for_each = var.builtin_configs
    content {
      policy_definition_id = data.azurerm_policy_definition.diagnostics[policy_definition_reference.value.name].id
      reference_id         = data.azurerm_policy_definition.diagnostics[policy_definition_reference.value.name].name
      parameter_values     = <<VALUE
{
    "logAnalytics": {
        "value": "${var.log_analytics_id}"
    },
    "logsEnabled": {
        "value": ${jsonencode(policy_definition_reference.value.logs_enabled)}
    },
    "metricsEnabled": {
        "value": ${jsonencode(policy_definition_reference.value.metrics_enabled)}
    },
    "profileName": {
        "value": "setbypolicy_logAnalytics"
    }
} 
VALUE
    }
  } 
  dynamic "policy_definition_reference" {
    for_each = var.configs
    content {
      policy_definition_id = "${var.management_group_id}/providers/Microsoft.Authorization/policyDefinitions/${policy_definition_reference.value.name}"
      reference_id         = policy_definition_reference.value.name
      parameter_values     = <<VALUE
{
    "logAnalytics": {
        "value": "${var.log_analytics_id}"
    },
    "logsEnabled": {
        "value": ${jsonencode(policy_definition_reference.value.logs_enabled)}
    },
    "metricsEnabled": {
        "value": ${jsonencode(policy_definition_reference.value.metrics_enabled)}
    }
} 
VALUE
    }
  }
  depends_on = [
    azurerm_policy_definition.diagnostics_firewall_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_aci_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_acr_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_activitylogs_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_aks_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_analysisservice_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_apimgmt_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_applicationgateway_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_automationaccount_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_batch_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_cdnendpoints_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_cognitiveservices_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_cosmosdb_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_databricks_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_datafactory_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_datalakeanalytics_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_datalakestore_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_eventgridsubscription_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_eventgridsystemtopic_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_eventgridtopic_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_eventhub_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_expressroute_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_frontdoor_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_hdinsight_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_iothub_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_keyvault_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_laworkspace_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_loadbalancer_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_logicappsise_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_logicappsstd_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_logicappswf_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_mariadb_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_mlworkspace_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_mysql_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_networksecuritygroups_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_nic_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_postgressql_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_powerbiembedded_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_publicip_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_recoveryvault_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_rediscache_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_relay_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_searchservices_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_servicebus_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_signalr_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_sqldbs_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_sqlelasticpools_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_sqlmanagedinstance_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_streamanalytics_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_timeseriesinsights_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_trafficmanager_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_virtualnetworks_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_vmss_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_vnetgw_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_webserverfarms_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_website_appservice_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_website_functionapp_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_wvdappgroup_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_wvdhostpools_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_wvdworkspace_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_p2s_vpn_log_analytics_workspace,
    azurerm_policy_definition.diagnostics_backup_vault_log_analytics_workspace,
  ]
}
