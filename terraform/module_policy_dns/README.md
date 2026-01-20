# DNS policy module

This module create Azure policy defenitions and one initiative from them.

Defenitions include:
- General
- site slot

Initiative include
- for each loop for basic private endpoints with all the given private endpoint types in a object
- custom - site slot

All the available configurations can be found in Microsoft documentation page:
https://learn.microsoft.com/en-us/azure/private-link/private-endpoint-dns

# Module call

```
module "dns" {
  source                               = "../../cicd_components/terraform/module_policy_dns"
  management_group_id                  = data.azurerm_management_group.policy_sandbox.id
  managed_identity_id                  = [data.azurerm_user_assigned_identity.azure_policy_private_endpoint_network_policy.id] # OPTIONAL
  location                             = local.location
  private_dns_zone_subscription_id     = "xxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxx"
  private_dns_zone_resource_group_name = "org-core-rg-connectivity"
  private_dns_zones = [
    {
      subresource      = "blob"
      resource_id_part = "Microsoft.Storage/storageAccounts"
      private_dns_zone = "privatelink.blob.core.windows.net"
    },
    {
      subresource      = "file"
      resource_id_part = "Microsoft.Storage/storageAccounts"
      private_dns_zone = "privatelink.file.core.windows.net"
    }
  ]
}
```
