# Defender policy module
This module create Azure policy defenitions and one initiative from them.

Defenitions include:
    Builtin policies
- Audit security center standard deployment
- Enable defender for sql server
- Enable defender for classic storage account
- Enable defender log export to log analytics
    Custom Policies
- security add defender security contact
- enable defender for services
- Configure Microsoft Defender CSPM plan

Initiative include
- adding email, notification level and role to notify for security contacts
- Enable defender for sql server and classic storage account resoruces
- Enable defender log export to log analytics
- for each loop for defender services to enable on subscription
- Configure Microsoft Defender CSPM plan will enable selected services for CSPM

Variables
- services variable can contain all or some services. All not listed services are Disabled. This means they are not added to the initiative.
- enabled_cspm_configuration is only needed if CloudPosture is set to standard. If it's not Standard the policy is not added to the initiative.

# Module call

```
module "defender" {
  source              = "../../cicd_components/terraform/module_policy_defender"
  management_group_id = data.azurerm_management_group.target_environment.id
  location            = local.location
  resource_names      = module.resource_names.policy
  security_contact = {
    email               = "esi.merkki@sample.fi"
    notifications_level = "High"
    notifications_role  = "Owner"
  }
  resourceGroupName   = "NetworkWatcherRG"
  workspaceResourceId = "/subscriptions/xxxxxxx-xxxx-xxxx-xxxx-xxxxxxxx/resourcegroups/c1j-core-rg-logs/providers/microsoft.operationalinsights/workspaces/c1j-core-la-logs"
  services = {
    VirtualMachines               = "Standard",
    SqlServers                    = "Standard",
    SqlserverVirtualMachines      = "Standard",
    OpenSourceRelationalDatabases = "Standard",
    AppServices                   = "Standard",
    StorageAccounts               = "Standard",
    KeyVaults                     = "Standard",
    Arm                           = "Standard",
    Containers                    = "Standard",
    CloudPosture                  = "Standard",
  }
  enabled_cspm_configuration = {
    sensitive_data_discovery                       = "false"
    container_registries_vulnerability_assessments = "false"
    agentless_discovery_for_kubernetes             = "false"
    agentless_vm_scanning                          = "false"
    entra_permissions_management                   = "false"
  }
  enabled_server_plan_configuration = {
    subPlan                            = "P2"
    isAgentlessVmScanningEnabled       = "true"
    isMdeDesignatedSubscriptionEnabled = "true"
  }
  enabled_key_vault_plan_configuration = {
    subPlan = "PerTransaction"
  }
  enabled_resource_manager_plan_configuration = {
    subPlan = "PerApiCall"
  }
}

```
