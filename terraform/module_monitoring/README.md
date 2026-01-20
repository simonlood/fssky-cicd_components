# monitoring module

This module create Azure monitoring alerts.

Alerts include resource specific and log analytics query based alerts:
- General
- site slot


All the available configurations can be found in Microsoft documentation page:
https://learn.microsoft.com/en-us/azure/private-link/private-endpoint-dns

# Module call

```
module "monitoring" {
  source                     = "../../cicd_components/terraform/module_monitoring"
  resource_location          = local.location
  resource_group_name        = azurerm_resource_group.monitoring.name
  action_group_ids           = [azurerm_monitor_action_group.cloud1.id]
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.monitoring.id
  enabled_log_analytics_monitorings = {
    data_factory_failed_pipeline  = false,
    data_factory_queued_pipeline  = false,
    data_factory_timeout_pipeline = false,
    sqldb_highcpu                 = false,
    sqldb_highmem                 = false,
    sqldb_highdtu                 = false,
    sqldb_highdwu                 = false,
    function_app                  = false,
    Logic_app                     = false,
    powerbi                       = false,
    storage_account_sas_usage     = false,
    key_vault_usege               = false,
    databricks_new_user           = false,
  }
  sql_database_ids     = []
  sql_dwu_database_ids = []
  sql_dtu_database_ids = []
  function_app_ids     = []
  virtual_machine_ids  = []
}
```
