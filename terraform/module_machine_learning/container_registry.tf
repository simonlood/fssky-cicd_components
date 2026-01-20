resource "azurerm_container_registry" "cr" {
  name                          = var.resource_names.container_registry
  resource_group_name           = azurerm_resource_group.machine_learning.name
  location                      = azurerm_resource_group.machine_learning.location
  sku                           = "Premium"
  admin_enabled                 = true
  tags                          = var.common_tags
  network_rule_bypass_option    = "AzureServices"
  public_network_access_enabled = false
  network_rule_set = [
    {
      default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : "Deny"
      bypass         = "AzureServices"
      ## Denying AzureServices makes it impossible for Machine Learning workspace to use container registry. Situation 2023-11 Juha
      ip_rule = [
        for ip in var.landing_zone_network.firewall_bypass_ips : {
          action   = "Allow"
          ip_range = "${ip}/32"
        }
      ]
      virtual_network = []
    },
  ]
}
