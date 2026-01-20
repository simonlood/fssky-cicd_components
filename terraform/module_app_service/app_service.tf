# Create Linux App Service with authentication enabled and allow access only from APIM

resource "azurerm_linux_web_app" "this" {
  for_each                      = { for app_service in var.app_services : app_service.app_service_name => app_service if lower(app_service.os_type) == "linux" }
  name                          = "${var.naming_prefix}-app-${each.value.app_service_name}-${var.naming_suffix}"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  service_plan_id               = azurerm_service_plan.linux[0].id
  https_only                    = "true"
  virtual_network_subnet_id     = each.value.vnet_integration_subnet_id
  public_network_access_enabled = false
  client_affinity_enabled       = each.value.client_affinity_enabled

  site_config {
    always_on                   = false
    vnet_route_all_enabled      = true
    scm_use_main_ip_restriction = true
    use_32_bit_worker           = each.value.use_32_bit_worker
    application_stack {
      dotnet_version = each.value.application_stack.dotnet_version
      python_version = each.value.application_stack.python_version
    }
  }

  auth_settings_v2 {
    auth_enabled           = true
    require_authentication = true
    unauthenticated_action = "Return401"
    require_https          = true
    http_route_api_prefix  = "/.auth"

    active_directory_v2 {
      client_id            = each.value.application_registration_client_id
      tenant_auth_endpoint = "https://sts.windows.net/${data.azuread_client_config.current.tenant_id}/v2.0"
      # NOTE: A setting with this name must exist in app_settings to function correctly.
      client_secret_setting_name = each.value.client_secret_setting_name
      # If one client_secret_setting_name or client_secret_certificate_thumbprint is specified, terraform won't write the client secret or secret certificate thumbprint back to app_setting, so make sure they are existed in app_settings to function correctly.
      client_secret_certificate_thumbprint = each.value.client_secret_certificate_thumbprint
      jwt_allowed_groups                   = each.value.jwt_allowed_groups
      jwt_allowed_client_applications      = each.value.jwt_allowed_client_applications
      www_authentication_disabled          = true
      allowed_groups                       = each.value.allowed_groups
      allowed_identities                   = each.value.allowed_identities
      allowed_applications                 = each.value.allowed_applications
      login_parameters                     = each.value.login_parameters
      allowed_audiences                    = each.value.allowed_audiences
    }

    login {
      allowed_external_redirect_urls    = []
      cookie_expiration_time            = "08:00:00"
      nonce_expiration_time             = "00:05:00"
      preserve_url_fragments_for_logins = false
      token_refresh_extension_time      = 72
      token_store_enabled               = true
      validate_nonce                    = true
    }
  }
  dynamic "connection_string" {
    for_each = each.value.connection_string
    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  app_settings = merge(
    { # Merge global settings with app specific setting
      "APPINSIGHTS_INSTRUMENTATIONKEY"             = "${azurerm_application_insights.app_insights.instrumentation_key}"
      "APPLICATIONINSIGHTS_CONNECTION_STRING"      = "${azurerm_application_insights.app_insights.connection_string}"
      "ApplicationInsightsAgent_EXTENSION_VERSION" = "~3"
    },
  each.value.app_settings)

  identity {
    type = "SystemAssigned"
  }

  # A Separate Azure Policy should automatically copy tags from the parent Resource Group.
  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

# Create Linux App Service with authentication enabled and allow access only from APIM
resource "azurerm_windows_web_app" "this" {
  for_each                      = { for app_service in var.app_services : app_service.app_service_name => app_service if lower(app_service.os_type) == "windows" }
  name                          = "${var.naming_prefix}-app-${each.value.app_service_name}-${var.naming_suffix}"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  service_plan_id               = azurerm_service_plan.windows[0].id
  https_only                    = "true"
  virtual_network_subnet_id     = each.value.vnet_integration_subnet_id
  public_network_access_enabled = false
  client_affinity_enabled       = each.value.client_affinity_enabled

  site_config {
    always_on                   = false
    vnet_route_all_enabled      = true
    scm_use_main_ip_restriction = true
    use_32_bit_worker           = each.value.use_32_bit_worker
    application_stack {
      dotnet_version      = each.value.application_stack.dotnet_version
      dotnet_core_version = each.value.application_stack.dotnet_core_version
    }
  }

  auth_settings_v2 {
    auth_enabled           = true
    require_authentication = true
    unauthenticated_action = "Return401"
    require_https          = true
    http_route_api_prefix  = "/.auth"

    active_directory_v2 {
      client_id            = each.value.application_registration_client_id
      tenant_auth_endpoint = "https://sts.windows.net/${data.azuread_client_config.current.tenant_id}/v2.0"
      # NOTE: A setting with this name must exist in app_settings to function correctly.
      client_secret_setting_name = each.value.client_secret_setting_name
      # If one client_secret_setting_name or client_secret_certificate_thumbprint is specified, terraform won't write the client secret or secret certificate thumbprint back to app_setting, so make sure they are existed in app_settings to function correctly.
      client_secret_certificate_thumbprint = each.value.client_secret_certificate_thumbprint
      jwt_allowed_groups                   = each.value.jwt_allowed_groups
      jwt_allowed_client_applications      = each.value.jwt_allowed_client_applications
      www_authentication_disabled          = true
      allowed_groups                       = each.value.allowed_groups
      allowed_identities                   = each.value.allowed_identities
      allowed_applications                 = each.value.allowed_applications
      login_parameters                     = each.value.login_parameters
      allowed_audiences                    = each.value.allowed_audiences
    }

    login {
      allowed_external_redirect_urls    = []
      cookie_expiration_time            = "08:00:00"
      nonce_expiration_time             = "00:05:00"
      preserve_url_fragments_for_logins = false
      token_refresh_extension_time      = 72
      token_store_enabled               = true
      validate_nonce                    = true
    }
  }

  app_settings = merge(
    { # Merge global settings with app specific setting
      "APPINSIGHTS_INSTRUMENTATIONKEY"             = "${azurerm_application_insights.app_insights.instrumentation_key}"
      "APPLICATIONINSIGHTS_CONNECTION_STRING"      = "${azurerm_application_insights.app_insights.connection_string}"
      "ApplicationInsightsAgent_EXTENSION_VERSION" = "~3"
    },
  each.value.app_settings)

  identity {
    type = "SystemAssigned"
  }
  dynamic "connection_string" {
    for_each = each.value.connection_string
    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  # A Separate Azure Policy should automatically copy tags from the parent Resource Group.
  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}
