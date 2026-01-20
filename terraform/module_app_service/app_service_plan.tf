resource "azurerm_service_plan" "linux" {
  # create one app service plan for all linux apps if there is any linux apps
  count                        = var.linux_app_service_plan.feature_enabled ? 1 : 0
  name                         = "${var.naming_prefix}-asp-linux-${var.naming_suffix}"
  location                     = var.location
  os_type                      = "Linux"
  resource_group_name          = var.resource_group_name
  sku_name                     = var.linux_app_service_plan.app_service_plan_sku_name
  app_service_environment_id   = var.linux_app_service_plan.app_service_environment_id
  maximum_elastic_worker_count = var.linux_app_service_plan.maximum_elastic_worker_count_in_elastic_plan
  worker_count                 = var.linux_app_service_plan.worker_count_in_plan
  per_site_scaling_enabled     = var.linux_app_service_plan.per_site_scaling_enabled
  zone_balancing_enabled       = var.linux_app_service_plan.zone_balancing_enabled

  # A Separate Azure Policy will automatically copy tags from the parent Resource Group.
  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

resource "azurerm_service_plan" "windows" {
  # create one app service plan for all linux apps if there is any linux apps
  count                        = var.windows_app_service_plan.feature_enabled ? 1 : 0
  name                         = "${var.naming_prefix}-asp-windows-${var.naming_suffix}"
  location                     = var.location
  os_type                      = "Windows"
  resource_group_name          = var.resource_group_name
  sku_name                     = var.windows_app_service_plan.app_service_plan_sku_name
  app_service_environment_id   = var.windows_app_service_plan.app_service_environment_id
  maximum_elastic_worker_count = var.windows_app_service_plan.maximum_elastic_worker_count_in_elastic_plan
  worker_count                 = var.windows_app_service_plan.worker_count_in_plan
  per_site_scaling_enabled     = var.windows_app_service_plan.per_site_scaling_enabled
  zone_balancing_enabled       = var.windows_app_service_plan.zone_balancing_enabled

  # A Separate Azure Policy will automatically copy tags from the parent Resource Group.
  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}
