# Requirements
- Service principal running the deployment must have
    - Priviliges to join the scale set to given network. f.ex "Network Contributor" RBAC-role.
- Storage account needs to have a valid VHD before scale set can be created OR
- module_shared_image_gallery is used to provide image version for the scale set. 

# Parameters
- if image_blob_uri is given a managed image is created for it. Scale set will then use the managed image for provisioning. This is a MANUAL way to give the image to the scale set. Updating the image will require transferring a new image to the blob storage and then updating the image_blob_uri in terraform configuration.
- if a shared image gallery source_image_id is given a shared image gallery recource is required (module_shared_image_gallery). This enables automatic version upgrades to scale sets using the same image and is therefore preferred alternative.

# Usage sample
main.tf calling the module can get the required variable values by using data - resources.

## For example
```hcl
data "azurerm_resource_group" "C1_reference_network" {
  name   = "C1_reference_network"
 }

data "azurerm_subnet" "AzureDevOpsAgents" {
  name         = "default"
  virtual_network_name = "c1dataref_HUBNETWORK"
  resource_group_name = "C1_reference_network"
 }

module "resource_names_devops_agent" {
  source = "../../shared/terraform/module_resource_names"
  name_prefix = "c1-devops-agent"
}

module "devops_agent" {
  source = "../../shared/terraform/module_devops_agent"
  resource_names = module.resource_names_devops_agent.outputs.names
  resource_group_name = data.azurerm_resource_group.C1_reference_network.name
  resource_group_location = data.azurerm_resource_group.C1_reference_network.location
  subnet_resource_id = data.azurerm_subnet.AzureDevOpsAgents.id
  image_blob_uri = "https://c1devopsagentimages.blob.core.windows.net/system/Microsoft.Compute/Images/images/packer-osDisk.e4b4ed47-483a-4ecb-9be3-2b231945306b.vhd"
}
```

***********************- OR ***************************

```hcl
module "devops_agent" {
  source = "../../shared/terraform/module_devops_agent"
  resource_group_name = data.azurerm_resource_group.target.name
  resource_group_location = data.azurerm_resource_group.target.location
  subnet_resource_id = data.azurerm_subnet.AzureDevOpsAgents.id
  source_image_id = "${module.shared_image_gallery.shared_image_gallery_resource_id}/images/devops_agent_ubuntu"
  resource_names = module.resource_names_devops_agent.outputs.names
  depends_on = [
    module.shared_image_gallery
  ]
}
```