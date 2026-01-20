# resource_names

Versio: 1.0.1

This module is meant to create standardized names for Cloud1 platform and core modules.
The module outputs dedicated sets of names for

- platform
- vending_machine
- core
- policy

Both prefix and suffix can be left empty and the names will be formed accordingly.

parameter "create_core_compatible_names_for_vending_machine" can be used to return level-4 names when creating full Core stack landing zones.
Otherways it returns names according to common convention.

## general naming reference

```
module "resource_names_dataplatform" {
  source      = "../../cicd_components/terraform/module_resource_names"
  name_prefix = "${var.ENVIRONMENT_IDENTIFIER}-dp"
  name_suffix = var.ENVIRONMENT_TYPE
}
output "resource_names_dataplatform" {
  value = module.resource_names_dataplatform.platform
}
```

## Core naming reference

```
module "resource_names_landing_zone" {
  source      = "../../cicd_components/terraform/module_resource_names"
  name_prefix = "${var.ENVIRONMENT_IDENTIFIER}-dp"
  name_suffix = "infra"
}
output "resource_names_landing_zone" {
  value = module.resource_names_landing_zone.vending_machine
}
```

## Tips

Module outputs can be inspected with terraform console

```
echo module.resource_names.platform | terraform console
```

Minimal setup for testing resource names on local workstation

```
## main.tf
terraform {
  required_providers {}
  backend "local" {}
}

module "resource_names" {
  source      = "C:/code/cloud1_core/cicd_components/terraform/module_resource_names"
#   name_prefix = "c1-dp-dev"
  name_suffix = "c1-dev"
}
```

## Release notes

### 1.0.1 (2024-12-27)

- Added support for Azure Virtual Desktop (AVD) naming convention
