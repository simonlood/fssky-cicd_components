resource "azurerm_storage_container" "state_containers" {
  provider              = azurerm.management
  name                  = var.resource_names.landing_zone_state_container
  storage_account_id    = var.backend.storage_account_id
  container_access_type = "private"
  lifecycle {
    prevent_destroy = false
  }
}
