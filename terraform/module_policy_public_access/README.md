# Public access policy module

This module create Azure policy defenitions and one initiative from them.

Defenitions include:
- General, with for_each loop that will create policies based on list of objects that will determine the settings for resource to be managed and if resource with public access is denied or just audited
- builtin policies that have resource specific way to check if public access is allowed
- custom policies that have resource specific way to check if public access is allowed and there is no builtin policy for the check

Initiative include
- for_each loop all general policies
- add builtin policies with determined setting to deny, audit or disable the policy
- custom policies with determined deny, audit or disable settings 

# Module call

This example have all tested settings with most Deny options available when tested.

```
module "policy_public_access" {
  source                            = "../../cicd_components/terraform/module_policy_public_access"
  management_group_id               = data.azurerm_management_group.policy_sandbox.id
  managed_identity_id               = [data.azurerm_user_assigned_identity.policy_umi.id]
  location                          = local.location
  resource_names                    = module.resource_names.policy
  key_vault_effect                  = "Deny"
  storage_account_effect            = "Deny"
  aks_effect                        = "Deny"
  function_app_effect               = "Deny"
  event_hub_effect                  = "Deny"
  event_grid_topic_effect           = "Deny"
  key_vault_hsm_effect              = "Deny"
  app_service_effect                = "Deny"
  file_sync_effect                  = "Deny"
  signalir_effect                   = "Deny"
  app_service_environment_effect    = "Deny"
  machine_learning_effect           = "Deny"
  databricks_effect                 = "Deny"
  postgre_sql_effect                = "Deny"
  log_analytics_effect              = "Deny"
  application_insights_effect       = "Deny"
  app_slot_effect                   = "Deny"
  automation_account_effect         = "Deny"
  sql_managed_instance_effect       = "Deny"
  virtual_desktop_hostpools_effect  = "Deny"
  mysql_flexible_server_effect      = "Deny"
  service_bus_namespace_effect      = "Deny"
  container_apps_environment_effect = "Deny"
  nic_pip_effect                    = "Deny"
  managed_disk_effect               = "Audit"
  public_access_audit_deny = [
    {
      name     = "posgreSQL"
      resource = "Microsoft.DBforPostgreSQL/servers"
      effect   = "Deny"
    },
    {
      name     = "mariaDB"
      resource = "Microsoft.DBforMariaDB/servers"
      effect   = "Deny"
    },
    {
      name     = "mySQL"
      resource = "Microsoft.DBforMySQL/servers"
      effect   = "Deny"
    },
    {
      name     = "cosmosDb"
      resource = "Microsoft.DocumentDB/databaseAccounts"
      effect   = "Deny"
    },
    {
      name     = "sqlDatabase"
      resource = "Microsoft.Sql/servers"
      effect   = "Deny"
    },
    {
      name     = "Databricks"
      resource = "Microsoft.Databricks/workspaces"
      effect   = "Deny"
    },
    {
      name     = "CognitiveServices"
      resource = "Microsoft.CognitiveServices/accounts"
      effect   = "Deny"
    },
    {
      name     = "EventHubRuleSet"
      resource = "Microsoft.EventHub/namespaces/networkRuleSets"
      effect   = "Deny"
    },
    {
      name     = "EventHub"
      resource = "Microsoft.EventHub/namespaces"
      effect   = "Deny"
    },
    {
      name     = "ContainerRegistry"
      resource = "Microsoft.ContainerRegistry/registries"
      effect   = "Deny"
    },
    {
      name     = "DataFactory"
      resource = "Microsoft.DataFactory/factories"
      effect   = "Deny"
    },
    {
      name     = "IotHubs"
      resource = "Microsoft.Devices/IotHubs"
      effect   = "Deny"
    },
    {
      name     = "Synapse"
      resource = "Microsoft.Synapse/workspaces"
      effect   = "Deny"
    },
    {
      name     = "AppConfigurationStore"
      resource = "Microsoft.AppConfiguration/configurationStores"
      effect   = "Deny"
    },
    {
      name     = "DataExplorer"
      resource = "Microsoft.Kusto/clusters"
      effect   = "Deny"
    },
    {
      name     = "CacheRedis"
      resource = "Microsoft.Cache/Redis"
      effect   = "Deny"
    },
    {
      name     = "IotHubDeviceUpdate"
      resource = "Microsoft.DeviceUpdate/accounts"
      effect   = "Deny"
    },
    {
      name     = "WebPubSub"
      resource = "Microsoft.SignalRService/webPubSub"
      effect   = "Deny"
    },
    {
      name     = "Attestation"
      resource = "Microsoft.Attestation/attestationProviders"
      effect   = "Deny"
    },
    {
      name     = "BotService"
      resource = "Microsoft.BotService/botServices"
      effect   = "Deny"
    },
    {
      name     = "BatchAccount"
      resource = "Microsoft.Batch/batchAccounts"
      effect   = "Deny"
    },
    {
      name     = "VirtualDesktop"
      resource = "Microsoft.DesktopVirtualization/workspaces"
      effect   = "Deny"
    },
    {
      name     = "ArcPrivateLinkScope"
      resource = "Microsoft.HybridCompute/privateLinkScopes"
      effect   = "Deny"
    },
    {
      name     = "MediaServices"
      resource = "Microsoft.Media/mediaservices"
      effect   = "Deny"
    },
    {
      name     = "RecoveryServicesVault"
      resource = "Microsoft.RecoveryServices/vaults"
      effect   = "Deny"
    },
    {
      name     = "StorageAccount"
      resource = "Microsoft.Storage/storageAccounts"
      effect   = "Deny"
    },
    {
      name     = "DesktopVirtualizationHostPool"
      resource = "Microsoft.DesktopVirtualization/hostPools"
      effect   = "Deny"
    },
    {
      name     = "IotApps"
      resource = "Microsoft.IoTCentral/iotApps"
      effect   = "Deny"
    },
    {
      name     = "IotHubDeviceProvisioning"
      resource = "Microsoft.Devices/provisioningServices"
      effect   = "Deny"
    },
    {
      name     = "Grafana"
      resource = "Microsoft.Dashboard/grafana"
      effect   = "Deny"
    },
    {
      name     = "Search"
      resource = "Microsoft.Search/searchServices"
      effect   = "Deny"
    },
    {
      name     = "EventGrid"
      resource = "Microsoft.EventGrid/domains"
      effect   = "Deny"
    }

  ]
}

```
