# Terraform Module: Azure Shared Image Gallery

## Purpose
This Terraform module provisions and manages an Azure Shared Image Gallery, which simplifies the management and distribution of VM images across your Azure environment. The module allows you to:

- Create and manage Azure Shared Image Galleries.
- Organize VM images into structured image definitions.
- Manage image versioning efficiently.

## How to Use

### Module Definition

Define the module in your Terraform configuration as follows:

```hcl
module "shared_image_gallery" {
  source = "path_to_your_module/shared_image_gallery"

  name                = "mySharedGallery"
  resource_group_name = "myResourceGroup"
  location            = "West Europe"

  tags = {
    environment = "production"
    team        = "devops"
  }
}
```

### Module Variables

| Variable Name       | Description                      | Type   | Example              |
|---------------------|----------------------------------|--------|----------------------|
| name                | Name of the Shared Image Gallery | string | "mySharedGallery"    |
| resource_group_name | Azure Resource Group name        | string | "myResourceGroup"    |
| location            | Azure location for resources     | string | "West Europe"        |
| tags                | Tags applied to resources        | map    | {environment="prod"} |

Refer to `module_variables.tf` for detailed variable definitions.

### Module Outputs

After deployment, the module provides the following outputs:

| Output Name            | Description                   |
|------------------------|-------------------------------|
| gallery_id             | The ID of the created gallery |
| gallery_name           | Name of the gallery created   |
| gallery_resource_group | Resource group of the gallery |

Refer to `module_output.tf` for detailed output definitions.

## Additional Information
- For additional configurations or customizations, refer to the Terraform `.tf` files provided.
- Ensure you have appropriate permissions and Azure credentials configured before deploying.

# Terraform Module: Azure Shared Image Gallery

## Purpose
This Terraform module provisions and manages an Azure Shared Image Gallery, which simplifies the management and distribution of VM images across your Azure environment. The module allows you to:

- Create and manage Azure Shared Image Galleries.
- Organize VM images into structured image definitions.
- Manage image versioning efficiently.

## How to Use

### 1. Module Definition

Define the module in your Terraform configuration as follows:

```hcl
module "shared_image_gallery" {
  source = "path_to_your_module/shared_image_gallery"

  name                = "mySharedGallery"
  resource_group_name = "myResourceGroup"
  location            = "West Europe"

  tags = {
    environment = "production"
    team        = "devops"
  }
}
```

### 2. Module Variables

| Variable Name       | Description                      | Type   | Example              |
|---------------------|----------------------------------|--------|----------------------|
| name                | Name of the Shared Image Gallery | string | "mySharedGallery"    |
| resource_group_name | Azure Resource Group name        | string | "myResourceGroup"    |
| location            | Azure location for resources     | string | "West Europe"        |
| tags                | Tags applied to resources        | map    | {environment="prod"} |

Refer to `module_variables.tf` for detailed variable definitions.

### 3. Module Outputs

After deployment, the module provides the following outputs:

| Output Name            | Description                   |
|------------------------|-------------------------------|
| gallery_id             | The ID of the created gallery |
| gallery_name           | Name of the gallery created   |
| gallery_resource_group | Resource group of the gallery |

Refer to `module_output.tf` for detailed output definitions.
