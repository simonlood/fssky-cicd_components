### Naming rules for each resource can be checked from here: https://docs.microsoft.com/en-us/azure/azure-resource-manager/management/resource-name-rules
### Abbreviations use MS recommendation when possible https://docs.microsoft.com/en-us/azure/cloud-adoption-framework/ready/azure-best-practices/resource-abbreviations

locals {
  avd_name_stubs = {
    # Azure Virtual Desktop
    host_pool         = "vdpool"
    application_group = "vdag"
    workspace         = "vdws"
    scaling_plan      = "vdscaling"
    compute_gallery   = "acg"

    # Resource groups
    resource_group_storage  = "rg-avd-storage"
    resource_group_common   = "rg-avd-common"
    resource_group_shared   = "rg-avd-shared"
    resource_group_network  = "rg-avd-network"
    resource_group_workload = "rg-avd-wl"

    # Network
    vnet            = "vnet-avd"
    subnet_private  = "pesnet-avd"
    subnet_workload = "snet-avd-wl"
    ngs_workload    = "nsg-avd-wl"
    hub_connection  = "vhub-avd"

    # Compute
    network_interface = "nic-avd"
    availability_set  = "avail-avd"
    nic               = "nic-avd"
    osdisk            = "osdisk-avd"
  }
}
