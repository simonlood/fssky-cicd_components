locals {
  logic_app_app_settings = {
    "FUNCTIONS_WORKER_RUNTIME"              = "dotnet"
    "WEBSITE_NODE_DEFAULT_VERSION"          = "~20"
#    "APPINSIGHTS_INSTRUMENTATIONKEY"        = azurerm_application_insights.app_insights.instrumentation_key
    "APPLICATIONINSIGHTS_CONNECTION_STRING" = azurerm_application_insights.app_insights.connection_string
  }
}

resource "azurerm_logic_app_standard" "logic_app_standard" {
  for_each                   = { for logic_app in var.logic_apps : logic_app.logic_app_name => logic_app }
  name                       = each.value.logic_app_name
  resource_group_name        = var.resource_group_name
  location                   = var.location
  app_service_plan_id        = each.value.app_service_id == null ? azurerm_service_plan.workflow[0].id : each.value.app_service_id
  storage_account_name       = azurerm_storage_account.storage_account_logs.name
  storage_account_access_key = azurerm_storage_account.storage_account_logs.primary_access_key
  version                    = each.value.version
  https_only                 = each.value.https_only
  virtual_network_subnet_id  = each.value.vnet_integration_subnet_id

  app_settings = merge(local.logic_app_app_settings, each.value.app_settings)

  dynamic "site_config" {
    for_each = [each.value.site_config]
    content {
      always_on                = site_config.value.always_on
      elastic_instance_minimum = site_config.value.elastic_instance_minimum
      vnet_route_all_enabled   = site_config.value.vnet_route_all_enabled
      ftps_state               = site_config.value.ftps_state
      dotnet_framework_version = site_config.value.dotnet_framework_version
      public_network_access_enabled =  each.value.public_network_access_enabled
      use_32_bit_worker_process = site_config.value.use_32_bit_worker_process

    }
  }

  identity {
    type = "SystemAssigned"
  }

  depends_on = [
    azurerm_storage_share.logic_app_standard
  ]

  lifecycle {
    ignore_changes = [
      app_settings,
      tags
    ]
  }
}

resource "azapi_resource_action" "logic_app_settings" {
  for_each    = { for logic_app in var.logic_apps : logic_app.logic_app_name => logic_app }
  type        = "Microsoft.Web/sites/config@2022-03-01"
  resource_id = "${azurerm_logic_app_standard.logic_app_standard[each.value.logic_app_name].id}/config/appsettings"
  method      = "PATCH"
  body        = {properties = merge(local.logic_app_app_settings, each.value.app_settings) }
}