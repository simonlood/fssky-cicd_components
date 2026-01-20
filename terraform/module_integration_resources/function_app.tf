locals {
  function_app_site_config = {
#    application_insights_key               = azurerm_application_insights.app_insights.instrumentation_key
    application_insights_connection_string = azurerm_application_insights.app_insights.connection_string
  }
}

resource "azurerm_linux_function_app" "this" {
  for_each                    = { for function_app in var.function_apps : function_app.function_app_name => function_app if lower(function_app.os_type) == "linux" }
  name                        = each.value.function_app_name
  resource_group_name         = var.resource_group_name
  location                    = var.location
  storage_account_name        = azurerm_storage_account.storage_account_logs.name
  storage_account_access_key  = azurerm_storage_account.storage_account_logs.primary_access_key
  service_plan_id             = each.value.app_service_id == null ? azurerm_service_plan.linux[0].id : each.value.app_service_id
  functions_extension_version = each.value.functions_extension_version
  virtual_network_subnet_id   = each.value.vnet_integration_subnet_id
  client_certificate_mode     = each.value.client_certificate_mode
  https_only                  = each.value.https_only 
  public_network_access_enabled =  each.value.public_network_access_enabled
  vnet_image_pull_enabled     = each.value.vnet_image_pull_enabled

  app_settings = merge({
    "WEBSITE_ENABLE_SYNC_UPDATE_SITE" = "false"
    "WEBSITE_RUN_FROM_PACKAGE"        = "1"
  }, each.value.app_settings)

  identity {
    type = "SystemAssigned"
  }

  dynamic "site_config" {
    for_each = [merge(each.value.site_config, local.function_app_site_config)]
    content {
      always_on                              = site_config.value.always_on
#      application_insights_key               = site_config.value.application_insights_key
      application_insights_connection_string = site_config.value.application_insights_connection_string
      vnet_route_all_enabled                 = site_config.value.vnet_route_all_enabled
      ftps_state                             = site_config.value.ftps_state
      elastic_instance_minimum               = site_config.value.elastic_instance_minimum
      dynamic "application_stack" {
        for_each = length(compact(values(site_config.value.application_stack))) == 0 ? [] : [site_config.value.application_stack]
        content {
          dotnet_version          = application_stack.value.dotnet_version
          python_version          = application_stack.value.python_version
          powershell_core_version = application_stack.value.powershell_core_version
          use_dotnet_isolated_runtime  = application_stack.value.use_dotnet_isolated_runtime
        }
      }
    }
  }

  dynamic "auth_settings" {
    for_each = each.value.auth_settings.enabled == true ? [each.value.auth_settings] : []
    content {
      enabled                       = auth_settings.value.enabled
      token_store_enabled           = auth_settings.value.token_store_enabled
      issuer                        = auth_settings.value.issuer
      runtime_version               = auth_settings.value.runtime_version
      unauthenticated_client_action = auth_settings.value.unauthenticated_client_action
      active_directory {
        client_id                  = auth_settings.value.active_directory.client_id
        allowed_audiences          = auth_settings.value.active_directory.allowed_audiences
        client_secret_setting_name = auth_settings.value.active_directory.client_secret_setting_name
      }
    }
  }

  lifecycle {
    ignore_changes = [
      app_settings["WEBSITE_RUN_FROM_PACKAGE"],
      app_settings["scm_type"],
      tags
    ]
  }
}

resource "azurerm_windows_function_app" "this" {
  for_each                    = { for function_app in var.function_apps : function_app.function_app_name => function_app if lower(function_app.os_type) == "windows" }
  name                        = each.value.function_app_name
  resource_group_name         = var.resource_group_name
  location                    = var.location
  storage_account_name        = azurerm_storage_account.storage_account_logs.name
  storage_account_access_key  = azurerm_storage_account.storage_account_logs.primary_access_key
  service_plan_id             = each.value.app_service_id == null ? azurerm_service_plan.windows[0].id : each.value.app_service_id
  functions_extension_version = each.value.functions_extension_version
  virtual_network_subnet_id   = each.value.vnet_integration_subnet_id
  client_certificate_mode     = each.value.client_certificate_mode
  https_only                  = each.value.https_only 
  public_network_access_enabled =  each.value.public_network_access_enabled
  vnet_image_pull_enabled     = each.value.vnet_image_pull_enabled

  app_settings = merge({
    "WEBSITE_ENABLE_SYNC_UPDATE_SITE" = "false"
    "WEBSITE_RUN_FROM_PACKAGE"        = "1"
  }, each.value.app_settings)

  identity {
    type = "SystemAssigned"
  }

  dynamic "site_config" {
    for_each = [merge(each.value.site_config, local.function_app_site_config)]
    content {
      always_on                              = site_config.value.always_on
#      application_insights_key               = site_config.value.application_insights_key
      application_insights_connection_string = site_config.value.application_insights_connection_string
      vnet_route_all_enabled                 = site_config.value.vnet_route_all_enabled
      ftps_state                             = site_config.value.ftps_state
      elastic_instance_minimum               = site_config.value.elastic_instance_minimum
      dynamic "application_stack" {
        for_each = length(compact(values(site_config.value.application_stack))) == 0 ? [] : [site_config.value.application_stack]
        content {
          dotnet_version          = application_stack.value.dotnet_version
          powershell_core_version = application_stack.value.powershell_core_version
        }
      }
    }
  }

  dynamic "auth_settings" {
    for_each = each.value.auth_settings.enabled == true ? [each.value.auth_settings] : []
    content {
      enabled                       = auth_settings.value.enabled
      token_store_enabled           = auth_settings.value.token_store_enabled
      issuer                        = auth_settings.value.issuer
      runtime_version               = auth_settings.value.runtime_version
      unauthenticated_client_action = auth_settings.value.unauthenticated_client_action
      active_directory {
        client_id                  = auth_settings.value.active_directory.client_id
        allowed_audiences          = auth_settings.value.active_directory.allowed_audiences
        client_secret_setting_name = auth_settings.value.active_directory.client_secret_setting_name
      }
    }
  }

  lifecycle {
    ignore_changes = [
      app_settings["WEBSITE_RUN_FROM_PACKAGE"],
      app_settings["scm_type"],
      tags
    ]
  }
}