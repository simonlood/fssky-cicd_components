# Cost Governance policy module

This module create Azure policy defenitions and one initiative from them.

Defenitions include:
- AHUB
- Disk
- plan
- public ip

Initiative include
- all Defenitions

# Module call

```
module "cost_governance" {
  source                               = "../../cicd_components/terraform/module_policy_cost_governance"
  management_group_id                  = data.azurerm_management_group.policy_sandbox.id
  managed_identity_id                  = [data.azurerm_user_assigned_identity.azure_policy_private_endpoint_network_policy.id] # OPTIONAL
  location                             = local.location # OPTIONAL
}
```
