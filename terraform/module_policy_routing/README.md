# Routing policy module

This module create Azure policy defenitions and one initiative from them.

Defenitions include:
- pe_route_foreced policy to force private endpoint settings on the subnet
- route_table policy to force routing table to be associated with the subnet

Initiative include
- pe_route_foreced policy
- route_table policy

# Module call

```
module "routing" {
  source                               = "../../cicd_components/terraform/module_policy_routing"
  management_group_id                  = data.azurerm_management_group.policy_sandbox.id
  managed_identity_id                  = [data.azurerm_user_assigned_identity.azure_policy.id] # OPTIONAL
  location                             = local.location
  enabled_policies = {
    pe_route_forced               = true
    audit_network_watcher_enabled = true
    link_route_table              = true
  }
}
```
