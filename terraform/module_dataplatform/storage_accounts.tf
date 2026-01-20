resource "azurerm_storage_account" "staging" {
  count               = var.dataplatform_create_storage_accounts ? 1 : 0
  name                = var.resource_names.storage_account_staging
  resource_group_name = azurerm_resource_group.dataplatform.name
  location            = azurerm_resource_group.dataplatform.location
  //account kind: at least if undefined then df triggers doesn't work. StorageV2 is working
  account_kind                     = "StorageV2"
  account_tier                     = "Standard"
  account_replication_type         = "LRS"
  tags                             = var.common_tags
  shared_access_key_enabled        = false
  allow_nested_items_to_be_public  = false
  default_to_oauth_authentication  = true
  cross_tenant_replication_enabled = false

  network_rules {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : var.allow_public_endpoint ? "Allow" : "Deny"
    bypass         = ["None", ]
    ip_rules       = var.landing_zone_network.firewall_bypass_ips
    dynamic "private_link_access" {
      for_each = var.databricks_workspace_etl_config.create_storage_databricks_access_connector_firewall_rules ? ["databricks"] : []
      content {
        endpoint_resource_id = "/subscriptions/*/resourcegroups/*/providers/Microsoft.Databricks/accessConnectors/*"
        endpoint_tenant_id   = data.azurerm_client_config.current.tenant_id
      }
    }
  }
  blob_properties {
    delete_retention_policy {
      days = 7
    }
    container_delete_retention_policy {
      days = 7
    }
    last_access_time_enabled = true
  }
}

resource "azurerm_storage_account" "internal" {
  count                            = (var.dataplatform_create_storage_accounts || var.enable_internal_log_export) ? 1 : 0
  name                             = var.resource_names.storage_account_internal
  resource_group_name              = azurerm_resource_group.dataplatform.name
  location                         = azurerm_resource_group.dataplatform.location
  account_kind                     = "StorageV2"
  account_tier                     = "Standard"
  account_replication_type         = "LRS"
  tags                             = var.common_tags
  shared_access_key_enabled        = false
  allow_nested_items_to_be_public  = false
  default_to_oauth_authentication  = true
  cross_tenant_replication_enabled = false

  network_rules {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : var.allow_public_endpoint ? "Allow" : "Deny"
    bypass         = ["None", ]
    ip_rules       = var.landing_zone_network.firewall_bypass_ips
    dynamic "private_link_access" {
      for_each = var.databricks_workspace_etl_config.create_storage_databricks_access_connector_firewall_rules ? ["databricks"] : []
      content {
        endpoint_resource_id = "/subscriptions/*/resourcegroups/*/providers/Microsoft.Databricks/accessConnectors/*"
        endpoint_tenant_id   = data.azurerm_client_config.current.tenant_id
      }
    }
  }
  blob_properties {
    delete_retention_policy {
      days = 7
    }
    container_delete_retention_policy {
      days = 7
    }
    last_access_time_enabled = true
  }
}

resource "azurerm_storage_account" "datalake" {
  count                             = var.dataplatform_create_storage_accounts ? 1 : 0
  name                             = var.resource_names.storage_account_datalake
  resource_group_name              = azurerm_resource_group.dataplatform.name
  location                         = azurerm_resource_group.dataplatform.location
  account_kind                     = "StorageV2"
  account_tier                     = "Standard"
  account_replication_type         = "GRS"
  is_hns_enabled                   = true
  shared_access_key_enabled        = false
  allow_nested_items_to_be_public  = false
  default_to_oauth_authentication  = true
  cross_tenant_replication_enabled = false

  tags = var.common_tags

  network_rules {
    default_action = var.landing_zone_network.feature_enabled == false ? "Allow" : var.allow_public_endpoint ? "Allow" : "Deny"
    bypass         = ["None", ]
    ip_rules       = var.landing_zone_network.firewall_bypass_ips
    dynamic "private_link_access" {
      for_each = var.databricks_workspace_etl_config.create_storage_databricks_access_connector_firewall_rules ? ["databricks"] : []
      content {
        endpoint_resource_id = "/subscriptions/*/resourcegroups/*/providers/Microsoft.Databricks/accessConnectors/*"
        endpoint_tenant_id   = data.azurerm_client_config.current.tenant_id
      }
    }
  }

  blob_properties {
    delete_retention_policy {
      days = 7
    }
    container_delete_retention_policy {
      days = 7
    }
    last_access_time_enabled = true
  }
}

resource "azurerm_storage_data_lake_gen2_filesystem" "datalake" {
  count              = var.dataplatform_create_storage_accounts ? 1 : 0
  name               = "datalake"
  storage_account_id = azurerm_storage_account.datalake[0].id
}
