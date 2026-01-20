resource "azurerm_api_management_api" "api" {
  name                  = length(var.api_version) > 0 ? "${var.api_name}-${var.api_version}" : "${var.api_name}"
  resource_group_name   = var.resource_group_name
  api_management_name   = var.apim_name
  revision              = var.api_revision
  version               = length(var.api_version) > 0 ? var.api_version : null
  version_set_id        = length(var.api_version) > 0 ? length(var.api_version_set_id) > 0 ? var.api_version_set_id[0] : azurerm_api_management_api_version_set.api_version_set[0].id : null
  display_name          = var.api_display_name
  service_url           = var.api_service_url
  path                  = length(var.api_path) > 0 ? var.api_path : var.api_display_name
  protocols             = var.api_protocols
  description           = var.api_description
  subscription_required = var.api_subscription_required
  api_type              = var.api_type == 1 ? "http" : "soap"
  import {
    content_format = var.api_type == 1 ? "openapi+json" : "wsdl"
    content_value = file(var.api_definition_filepath)
  }
}

resource "azurerm_api_management_api_version_set" "api_version_set" {
  count               = length(var.api_version_set_id) > 0 || length(var.api_version) == 0 ? 0 : 1
  name                = var.api_name
  resource_group_name = var.resource_group_name
  api_management_name = var.apim_name
  display_name        = var.api_display_name
  versioning_scheme   = "Segment"
}


locals {
  backend_auth_target = var.default_policy_backend_audience != "" ? var.default_policy_backend_audience : var.default_policy_backend_full_scope
  backend_auth_key    = replace(replace(lower(local.backend_auth_target), "api://", ""), "/.default", "")
}
