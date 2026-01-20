variable "resource_names" {
  description = "Map including resource names. Using resource_names module is recommended"
  type        = map(any)
}
variable "resource_group_name" {
  description = "Name of the resource group where agent image and scale set will be deployed"
}
variable "resource_group_location" {
  description = "Location of the resource group where agent image and scale set will be deployed"
}
variable "subnet_resource_id" {
  description = "Resource id of the subnet where agent vm will connect it's nic"
}
variable "image_blob_uri" {
  description = "URI for storage blob VHD-image. Storage needs to be in the same subscription as scale set and service connection needs to have read priviliges to it. Only image_blob_uri or source_image_id can be given at the same time"
  default     = ""
}
variable "source_image_id" {
  description = "Resource ID of the shared image in shared image gallery. Only image_blob_uri or source_image_id can be given at the same time"
  default     = ""
}
variable "agent_admin_password" {
  description = "Password that can be used to sign in running agent. If one is not given it will be generated in the module"
  default     = ""
}
variable "scaleset_operating_system" {
  description = "Options 'windows' and 'linux'. This controls the type od created scale set and the seed image"
  default     = "windows"
}
variable "scaleset_sku" {
  description = "Override default SKU for agent"
  default     = "Standard_F2"
}
variable "common_tags" {
  description = "Tags to be added to all modules resources"
  type        = map(string)
  default     = {}
}
