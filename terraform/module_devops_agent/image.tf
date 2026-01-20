resource "azurerm_image" "agent" {
  count               = var.image_blob_uri == "" ? 0 : 1
  name                = "devops_agent_ubuntu2204"
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  tags                = var.common_tags
  os_disk {
    os_type      = "Linux"
    os_state     = "Generalized"
    blob_uri     = var.image_blob_uri
    storage_type = "StandardSSD_LRS"
  }
}
