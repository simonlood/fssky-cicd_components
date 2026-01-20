resource "azurerm_service_plan" "linux" {
  count               = length([for function_app in var.function_apps : function_app.function_app_name if lower(function_app.os_type) == "linux" && function_app.app_service_id == null]) > 0 ? 1 : 0
  name                = var.resource_names.app_service_plan_linux
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.app_service_plan_linux.sku_name

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

resource "azurerm_service_plan" "windows" {
  count               = length([for function_app in var.function_apps : function_app.function_app_name if lower(function_app.os_type) == "windows" && function_app.app_service_id == null]) > 0 ? 1 : 0
  name                = var.resource_names.app_service_plan_windows
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Windows"
  sku_name            = var.app_service_plan_windows.sku_name

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

resource "azurerm_service_plan" "workflow" {
  count                    = length(compact(var.logic_apps[*].app_service_id)) == 0 && length(var.logic_apps) > 0 ? 1 : 0
  name                     = var.resource_names.app_service_plan_workflow
  resource_group_name      = var.resource_group_name
  location                 = var.location
  per_site_scaling_enabled = var.app_service_plan_workflow.per_site_scaling_enabled
  os_type                  = "Windows"
  sku_name                 = var.app_service_plan_workflow.sku_name

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}