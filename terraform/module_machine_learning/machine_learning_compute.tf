resource "azurerm_machine_learning_compute_cluster" "image_build_compute" {
  name                          = var.resource_names.image_build_compute
  location                      = azurerm_resource_group.machine_learning.location
  vm_priority                   = "Dedicated"
  vm_size                       = "STANDARD_D2S_V3"
  machine_learning_workspace_id = azurerm_machine_learning_workspace.mlworkspace.id
  subnet_resource_id            = var.landing_zone_network.machine_learning_private_subnet.id
  scale_settings {
    min_node_count                       = 0
    max_node_count                       = 1
    scale_down_nodes_after_idle_duration = "PT30S" # 30 seconds
  }
  identity {
    type = "SystemAssigned"
  }
}
