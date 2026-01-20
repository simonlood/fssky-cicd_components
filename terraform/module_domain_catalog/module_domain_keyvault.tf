resource "azurerm_key_vault" "keyvault" {
  provider                   = azurerm.solution
  for_each                   = { for domain in var.domains : domain.domain_name => domain if domain.data_domain_configuration.feature_enabled }
  name                       = each.value.resource_names.keyvault
  resource_group_name        = azurerm_resource_group.domain[each.value.domain_name].name
  location                   = azurerm_resource_group.domain[each.value.domain_name].location
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  enable_rbac_authorization  = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = each.value.data_domain_configuration.key_vault_purge_protection_enabled
  tags                       = var.common_tags

  network_acls {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : var.allow_public_endpoint ? "Allow" : "Deny"
    ## Denying AzureServices makes it impossible for AzureDatabricks to read secret through Keyvault backed secret scope. Situation 2022-12 Patrick, Arttu
    bypass   = "AzureServices"
    ip_rules = var.landing_zone_network.firewall_bypass_ips
  }
  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

#------------------KEY VAULT PRIVATE ENDPOINT--------------------
resource "azurerm_private_endpoint" "key_vault_private_endpoint" {
  provider = azurerm.solution
  for_each = { for domain in var.domains : domain.domain_name => domain if
    alltrue([
      var.landing_zone_network.feature_enabled,
      domain.data_domain_configuration.feature_enabled
  ]) }
  name                = each.value.resource_names.private_endpoint_keyvault
  resource_group_name = var.landing_zone_network.virtual_network.resource_group_name
  location            = var.landing_zone_network.virtual_network.location
  subnet_id           = var.landing_zone_network.dataplatform_private_subnet.id
  tags                = var.common_tags

  private_service_connection {
    name                           = each.value.resource_names.private_endpoint_keyvault
    private_connection_resource_id = azurerm_key_vault.keyvault[each.value.domain_name].id
    is_manual_connection           = false
    subresource_names              = ["Vault"]
  }
  lifecycle {
    ignore_changes = [
      private_dns_zone_group
    ]
  }
}
