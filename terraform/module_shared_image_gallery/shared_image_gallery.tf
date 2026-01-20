resource "azurerm_shared_image_gallery" "gallery" {
  name                = var.resource_names.shared_image_gallery
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  description         = "This gallery publishes images for Data Hub, including DevOps agents"
  tags                = var.common_tags
}

resource "azurerm_shared_image" "devops_agent_ubuntu" {
  name                = "devops_agent_ubuntu2204"
  gallery_name        = azurerm_shared_image_gallery.gallery.name
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  os_type             = "Linux"
  tags                = var.common_tags
  identifier {
    publisher = "Cloud1"
    offer     = "devops_agent_ubuntu"
    sku       = "latest"
  }
}
resource "azurerm_shared_image" "devops_agent_windows" {
  name                = "devops_agent_windows2022"
  gallery_name        = azurerm_shared_image_gallery.gallery.name
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  os_type             = "Windows"
  tags                = var.common_tags
  identifier {
    publisher = "Cloud1"
    offer     = "devops_agent_windows"
    sku       = "latest"
  }
}
