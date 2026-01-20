resource "azurerm_private_endpoint" "logic_app_standard" {
  for_each            = { for logic_app in var.logic_apps : logic_app.logic_app_name => logic_app if logic_app.private_endpoint_subnet_id != null }
  name                = each.value.private_endpoint_name
  resource_group_name = var.resource_group_name
  location            = var.location
  subnet_id           = each.value.private_endpoint_subnet_id

  private_service_connection {
    name                           = each.value.logic_app_name
    private_connection_resource_id = azurerm_logic_app_standard.logic_app_standard[each.value.logic_app_name].id
    subresource_names              = ["sites"]
    is_manual_connection           = false
  }

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}

resource "azurerm_private_endpoint" "windows_function_app" {
  for_each            = { for function_app in var.function_apps : function_app.function_app_name => function_app if function_app.private_endpoint_subnet_id != null && lower(function_app.os_type) == "windows" }
  name                = each.value.private_endpoint_name
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = each.value.private_endpoint_subnet_id

  private_service_connection {
    name                           = each.value.function_app_name
    private_connection_resource_id = azurerm_windows_function_app.this[each.value.function_app_name].id
    subresource_names              = ["sites"]
    is_manual_connection           = false
  }

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}

resource "azurerm_private_endpoint" "linux_function_app" {
  for_each            = { for function_app in var.function_apps : function_app.function_app_name => function_app if function_app.private_endpoint_subnet_id != null && lower(function_app.os_type) == "linux" }
  name                = each.value.private_endpoint_name
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = each.value.private_endpoint_subnet_id

  private_service_connection {
    name                           = each.value.function_app_name
    private_connection_resource_id = azurerm_linux_function_app.this[each.value.function_app_name].id
    subresource_names              = ["sites"]
    is_manual_connection           = false
  }

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}

resource "azurerm_private_endpoint" "storage_account_logs_blob" {
  count               = var.storage_account_logs.private_endpoint_subnet_id == null ? 0 : 1
  name                = var.resource_names.private_endpoint_storage_account_logs_blob
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.storage_account_logs.private_endpoint_subnet_id

  private_service_connection {
    name                           = var.resource_names.private_endpoint_storage_account_logs_blob
    private_connection_resource_id = azurerm_storage_account.storage_account_logs.id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }

  depends_on = [
    azurerm_private_endpoint.storage_account_logs_table
  ]

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}

resource "azurerm_private_endpoint" "storage_account_logs_table" {
  count               = var.storage_account_logs.private_endpoint_subnet_id == null ? 0 : 1
  name                = var.resource_names.private_endpoint_storage_account_logs_table
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.storage_account_logs.private_endpoint_subnet_id

  private_service_connection {
    name                           = var.resource_names.private_endpoint_storage_account_logs_table
    private_connection_resource_id = azurerm_storage_account.storage_account_logs.id
    subresource_names              = ["table"]
    is_manual_connection           = false
  }

  depends_on = [
    azurerm_private_endpoint.storage_account_logs_file
  ]

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}

resource "azurerm_private_endpoint" "storage_account_logs_file" {
  count               = var.storage_account_logs.private_endpoint_subnet_id == null ? 0 : 1
  name                = var.resource_names.private_endpoint_storage_account_logs_file
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.storage_account_logs.private_endpoint_subnet_id

  private_service_connection {
    name                           = var.resource_names.private_endpoint_storage_account_logs_file
    private_connection_resource_id = azurerm_storage_account.storage_account_logs.id
    subresource_names              = ["file"]
    is_manual_connection           = false
  }

  depends_on = [
    azurerm_private_endpoint.storage_account_logs_queue
  ]

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}

resource "azurerm_private_endpoint" "storage_account_logs_queue" {
  count               = var.storage_account_logs.private_endpoint_subnet_id == null ? 0 : 1
  name                = var.resource_names.private_endpoint_storage_account_logs_queue
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.storage_account_logs.private_endpoint_subnet_id

  private_service_connection {
    name                           = var.resource_names.private_endpoint_storage_account_logs_queue
    private_connection_resource_id = azurerm_storage_account.storage_account_logs.id
    subresource_names              = ["queue"]
    is_manual_connection           = false
  }

  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}