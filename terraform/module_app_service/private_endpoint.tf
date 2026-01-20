#Private endpoint
resource "azurerm_private_endpoint" "app_service" {
  for_each            = { for app_service in var.app_services : app_service.app_service_name => app_service }
  name                = "${var.naming_prefix}-pe-app-${each.value.app_service_name}-${var.naming_suffix}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id

  private_service_connection {
    name                           = "${var.naming_prefix}-con-pe-app-${each.value.app_service_name}-${var.naming_suffix}"
    private_connection_resource_id = lower(each.value.os_type) == "linux" ? azurerm_linux_web_app.this[each.value.app_service_name].id : azurerm_windows_web_app.this[each.value.app_service_name].id
    is_manual_connection           = false
    subresource_names              = ["sites"]
  }

  ## A Separate Azure Policy will automatically bind the PE to the Private DNS Zone.
  ## A Separate Azure Policy will automatically copy tags from the parent Resource Group.
  lifecycle {
    ignore_changes = [
      private_dns_zone_group,
      tags
    ]
  }
}
