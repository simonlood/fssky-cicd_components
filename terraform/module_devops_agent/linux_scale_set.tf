resource "azurerm_linux_virtual_machine_scale_set" "devops_agent_linux" {
  count               = var.scaleset_operating_system == "linux" ? 1 : 0
  name                = var.resource_names.virtual_machine_scale_set_linux
  resource_group_name = var.resource_group_name
  location            = var.resource_group_location
  sku                 = var.scaleset_sku
  instances           = 1
  admin_username      = "c1admin"
  admin_password      = var.agent_admin_password == "" ? random_password.agent_admin_password.result : var.agent_admin_password
  tags                = var.common_tags
  # These settings are required in order to make devops services agent pool scale set feature work
  disable_password_authentication = false
  overprovision                   = false
  single_placement_group          = false
  upgrade_mode                    = "Manual"

  source_image_id = var.source_image_id == "" ? azurerm_image.agent[0].id : var.source_image_id

  os_disk {
    storage_account_type = "StandardSSD_LRS"
    caching              = "ReadOnly"
  }

  network_interface {
    name    = "azure_devops_agent"
    primary = true

    ip_configuration {
      name      = "internal"
      primary   = true
      subnet_id = var.subnet_resource_id
    }
  }

  # It's possible to configure these settings through Azure Devops portal.
  lifecycle {
    ignore_changes = [
      instances, single_placement_group, overprovision, tags, scale_in
    ]
  }
  # Setting boot diagnostics to null enables serial console for troubleshooting
  boot_diagnostics {
    storage_account_uri = null
  }
}
