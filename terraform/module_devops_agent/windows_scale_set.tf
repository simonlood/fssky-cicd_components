resource "azurerm_windows_virtual_machine_scale_set" "devops_agent_windows" {
  count                = var.scaleset_operating_system == "windows" ? 1 : 0
  name                 = var.resource_names.virtual_machine_scale_set_windows
  computer_name_prefix = "devops"
  resource_group_name  = var.resource_group_name
  location             = var.resource_group_location
  sku                  = var.scaleset_sku
  instances            = 1
  admin_username       = "c1admin"
  admin_password       = var.agent_admin_password == "" ? random_password.agent_admin_password.result : var.agent_admin_password

  # These settings are required in order to make devops services agent pool scale set feature work
  overprovision          = false
  single_placement_group = false
  upgrade_mode           = "Manual"

  # If source image reference is given when module is initiated, it is used to create the scale set. 
  source_image_id = var.source_image_id != "" ? var.source_image_id : null
  # Other ways Microsoft image is used
  dynamic "source_image_reference" {
    for_each = var.source_image_id == "" ? toset(["1"]) : []
    content {
      publisher = "MicrosoftWindowsServer"
      offer     = "WindowsServer"
      sku       = "2022-datacenter-smalldisk"
      version   = "latest"
    }
  }

  os_disk {
    storage_account_type = "StandardSSD_LRS"
    caching              = "ReadOnly"
    disk_size_gb         = 300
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
