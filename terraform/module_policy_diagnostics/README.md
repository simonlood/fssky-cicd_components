# Diagnostics policy module

This module create Azure policy defenitions, one initiative from them. Assignment for the initiative and remediation task for the assingment.

# Module call

```
module "diagnostics" {
  source              = "../../cicd_components/terraform/module_policy_diagnostics"
  management_group_id = data.azurerm_management_group.policy_sandbox.id
  managed_identity_id = [data.azurerm_user_assigned_identity.policy_umi.id]
  resource_names      = module.resource_names.policy
  log_analytics_id    = "/subscriptions/xxxxxxx-xxxx-xxxx-xxxx-xxxxxxx/resourcegroups/xxxxx/providers/microsoft.operationalinsights/workspaces/xxxxxx"
  builtin_configs = [
    {
      name            = "Configure diagnostic settings for Blob Services to Log Analytics workspace"
      logs_enabled    = true
      metrics_enabled = false
    },
    {
      name            = "Configure diagnostic settings for File Services to Log Analytics workspace"
      logs_enabled    = true
      metrics_enabled = false
    },
    {
      name            = "Configure diagnostic settings for Table Services to Log Analytics workspace"
      logs_enabled    = true
      metrics_enabled = false
    },
    {
      name            = "Configure diagnostic settings for Queue Services to Log Analytics workspace"
      logs_enabled    = true
      metrics_enabled = false
    }
  ]
  configs = [
    {
      name            = "c1j-firewall-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-p2s-vpn-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-aci-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-acr-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-activitylogs-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-aks-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-analysisservice-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-apimgmt-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-applicationgateway-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-automationaccount-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-batch-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-cdnendpoints-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-cognitiveservices-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-cosmosdb-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-databricks-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-datafactory-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-datalakeanalytics-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-datalakestore-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-eventgridsubscription-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-eventgridsystemtopic-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-eventgridtopic-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-eventhub-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-expressroute-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-frontdoor-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-hdinsight-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-iothub-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-keyvault-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-laworkspace-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-loadbalancer-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-logicappsise-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-logicappsstd-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-logicappswf-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-mariadb-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-mlworkspace-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-mysql-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-networksecuritygroups-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-nic-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-postgressql-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-powerbiembedded-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-publicip-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-recoveryvault-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-rediscache-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-relay-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-searchservices-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-servicebus-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-signalr-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-sqldbs-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-sqlelasticpools-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-sqlmanagedinstance-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-streamanalytics-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-timeseriesinsights-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-trafficmanager-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-virtualnetworks-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-vmss-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-vnetgw-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-webserverfarms-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-website-appservice-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-website-functionapp-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-wvdappgroup-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-wvdhostpools-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-wvdworkspace-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
    {
      name            = "c1j-backup-vault-log-analytics-workspace"
      logs_enabled    = "True"
      metrics_enabled = "False"
    },
  ]
}
```
