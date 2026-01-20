
#----------------------------- INPUT ---------------------------------
variable "name_prefix" {
  description = "Root prefix for names. Will be added in the FRONT of resource abbreviations"
  default     = ""
  type        = string
}

variable "name_suffix" {
  description = "Suffix for names name, e.g. environment `\"dev\"`, `\"test\"`, `\"cicd\"`, `\"stg\"`, `\"prod\"` `\"infra\"`"
  default     = ""
  type        = string
}

variable "create_core_compatible_names_for_vending_machine" {
  description = "Toggles if LZ names should indicate level-4, as part of full Core deployment"
  default     = true
}

#----------------------------- LOGIC ---------------------------------

locals {
  # Compute the standard resource prefix according to naming conventions
  prefix = var.name_prefix == "" ? var.name_prefix : lower("${var.name_prefix}-")
  # If suffix has been provided, make sure it's in lowercase
  suffix = var.name_suffix == "" ? var.name_suffix : lower("-${var.name_suffix}")

  replace_resource_names = [
    "container_registry",
    "windows_virtual_machine_ir",
    "storage_account_staging",
    "storage_account_log",
    "storage_account_datalake",
    "storage_account_internal",
    "storage_account_external",
    "storage_account_virtual_machines",
    "storage_account_backend",
    "shared_image_gallery",
    "landing_zone_state_container",
    "storage_account_core",
    "storage_account_vending_machine",
    "fabric_capacity",
  ]

  # This will become the single output of this module
  platform = {
    # These values can be used to prefix resource names
    names = { for key, value in local.platform_name_stubs : key => contains(local.replace_resource_names, key) ? replace("${local.prefix}${value}${local.suffix}", "-", "") : "${local.prefix}${value}${local.suffix}" }
  }

  vending_machine = {
    # These values can be used to prefix resource names for vending machine
    names = { for key, value in local.vending_machine_name_stubs : key => contains(local.replace_resource_names, key) ? replace("${local.prefix}${value}${local.suffix}", "-", "") : "${local.prefix}${value}${local.suffix}" }
  }

  core = {
    # These values can be used to prefix resource names for core
    names = { for key, value in local.core_name_stubs : key => contains(local.replace_resource_names, key) ? replace("${local.prefix}${value}${local.suffix}", "-", "") : "${local.prefix}${value}${local.suffix}" }
  }

  policy = {
    # These values can be used to prefix resource names for policy
    names = { for key, value in local.policy_name_stubs : key => var.name_prefix == "" ? "${value}" : "${var.name_prefix} ${value}" }
  }

  avd = {
    # These values can be used to prefix resource names for avd
    names = { for key, value in local.avd_name_stubs : key => contains(local.replace_resource_names, key) ? replace("${local.prefix}${value}${local.suffix}", "-", "") : "${local.prefix}${value}${local.suffix}" }
  }
}

#----------------------------- OUTPUT ---------------------------------

output "platform" {
  description = "Names for C1 platform (dataplatform & Integration Platform) module instances"
  value       = local.platform.names
}

output "vending_machine" {
  description = "Names for C1 vending machine module instances"
  value       = local.vending_machine.names
}

output "core" {
  description = "Names for C1 Core module instances"
  value       = local.core.names
}

output "policy" {
  description = "Names for C1 Policy module instances"
  value       = local.policy.names
}

output "avd" {
  description = "Names for C1 AVD module instances"
  value       = local.avd.names
}
