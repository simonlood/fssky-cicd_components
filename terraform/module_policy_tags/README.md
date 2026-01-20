# Azure Policy Tags Module

## Summary

The `module_policy_tags` is a Terraform module designed to enforce and manage Azure resource tagging policies at the management group level. This module creates custom Azure Policy definitions, combines them into a policy initiative (set), assigns the initiative to a management group, and provides automated remediation capabilities.

## Purpose

The primary purposes of this module are:

1. **Tag Governance**: Enforce consistent tagging standards across Azure resources and resource groups
2. **Compliance Management**: Ensure resources meet organizational tagging requirements
3. **Automated Remediation**: Automatically apply missing tags to resources and resource groups
4. **Audit and Monitoring**: Identify resources that don't comply with tagging policies

## Key Features

### Tag Enforcement
- **Resource Group Tag Requirements**: Enforces mandatory tags on resource groups including:
  - `owner`: Resource owner identification
  - `technical-owner`: Technical contact information
  - `env-type`: Environment type (prod, test, dev)
  - `criticality`: Business criticality level (1-critical, 2-normal, 3-low)
  - `sla`: Service Level Agreement (8-16/5, 7-18/5, 24/7)
  - `documentation`: Documentation reference
  - `deployed-by`: Deployment method identifier
  - `deployment-type`: Deployment technology (terraform, bicep, portal)
  - `app-id`: Application identifier

### Automated Tag Management
- **Tag Inheritance**: Resources automatically inherit tags from their parent resource groups
- **Tag Addition**: Automatically adds specified general tags to resource groups
- **Exclusions**: Supports excluding specific resource groups from tag enforcement (e.g., NetworkWatcherRG)

### Policy Components
- **Custom Policy Definitions**: Creates tailored policies for specific tagging requirements
- **Built-in Policy Integration**: Leverages Azure built-in policies for tag inheritance
- **Policy Initiative**: Bundles all policies into a cohesive set
- **Policy Assignment**: Assigns the initiative to the specified management group
- **Remediation Tasks**: Automatically fixes non-compliant resources

## Module Structure

```
module_policy_tags/
├── README.md                                          # This documentation
├── assingment.tf                                      # Policy assignment configuration
├── module_main.tf                                     # Terraform provider configuration
├── module_output.tf                                   # Module outputs
├── module_variables.tf                                # Input variables
├── policy_builtins.tf                                 # Built-in policy references
├── policy_custom_add_tag_to_resource_group.tf         # Custom policy for adding tags to RGs
├── policy_custom_audit_tags_on_resources.tf           # Custom policy for auditing resource tags
├── policy_custom_require_tags_on_resource_groups.tf   # Custom policy for required RG tags
├── policy_custom_require_tags_on_resources.tf         # Custom policy for required resource tags
├── policy_initiative.tf                               # Policy set definition
└── remedition.tf                                      # Remediation tasks
```

## Usage

### Basic Example

```hcl
module "policy_tags" {
  source = "./module_policy_tags"
  
  resource_names = {
    tags_initiative_name                      = "Corporate Tagging Standards"
    tags_initiative_description               = "Enforces corporate tagging standards across all resources"
    tags_assignment_name                      = "Corporate Tags Assignment"
    tags_assignment_description               = "Assignment of corporate tagging policies"
    tags_rg_tag_policy_name                  = "Add Required Tags to Resource Groups"
    tags_rg_tag_policy_description           = "Automatically adds required tags to resource groups"
    tags_required_tags_on_resource_groups_name = "Require Tags on Resource Groups"
    tags_required_tags_on_resource_groups_description = "Ensures resource groups have all required tags"
    tags_audit_tags_on_resources_name        = "Audit Tags on Resources"
    tags_audit_tags_on_resources_description = "Audits resources for compliance with tagging standards"
  }
  
  management_group_id = "/providers/Microsoft.Management/managementGroups/your-mg-id"
  location           = "West Europe"
  
  general_tag = {
    "cost-center"    = "IT-001"
    "business-unit"  = "Technology"
    "data-classification" = "internal"
  }
  
  excluded_rgs = [
    "NetworkWatcherRG",
    "DefaultResourceGroup-WEU"
  ]
}
```

### Advanced Example with Managed Identity

```hcl
module "policy_tags" {
  source = "./module_policy_tags"
  
  resource_names = var.resource_names
  management_group_id = data.azurerm_management_group.root.id
  location = "West Europe"
  
  # Use existing managed identity for remediation
  managed_identity_id = [
    azurerm_user_assigned_identity.policy_remediation.id
  ]
  
  general_tag = {
    "cost-center"         = "CORP-IT-001"
    "business-unit"       = "Information Technology"
    "data-classification" = "internal"
    "backup-required"     = "yes"
    "monitoring-required" = "yes"
  }
  
  excluded_rgs = [
    "NetworkWatcherRG",
    "DefaultResourceGroup-WEU",
    "MC_*" # Exclude AKS managed resource groups
  ]
}
```

## Input Variables

| Variable              | Type           | Description                                    | Default                | Required |
| --------------------- | -------------- | ---------------------------------------------- | ---------------------- | -------- |
| `resource_names`      | `map(any)`     | Map containing resource names and descriptions | -                      | Yes      |
| `management_group_id` | `string`       | Target management group resource ID            | -                      | Yes      |
| `managed_identity_id` | `list(string)` | Managed identity ID for policy remediation     | `[]`                   | No       |
| `general_tag`         | `any`          | Tags to add for general resource groups        | `{}`                   | No       |
| `excluded_rgs`        | `list(string)` | Resource groups excluded from tag enforcement  | `["NetworkWatcherRG"]` | No       |
| `location`            | `string`       | Policy assignment location                     | `"west europe"`        | No       |

### Resource Names Map Structure

The `resource_names` variable should contain the following keys:

```hcl
resource_names = {
  tags_initiative_name                                  = "Initiative display name"
  tags_initiative_description                           = "Initiative description"
  tags_assignment_name                                  = "Assignment display name"
  tags_assignment_description                           = "Assignment description"
  tags_rg_tag_policy_name                               = "RG tag policy display name"
  tags_rg_tag_policy_description                        = "RG tag policy description"
  tags_required_tags_on_resource_groups_name            = "Required RG tags policy name"
  tags_required_tags_on_resource_groups_description     = "Required RG tags policy description"
  tags_audit_tags_on_resources_name                     = "Audit resources policy name"
  tags_audit_tags_on_resources_description              = "Audit resources policy description"
}
```

## Outputs

| Output          | Description                                 |
| --------------- | ------------------------------------------- |
| `policy_set_id` | The ID of the created policy set definition |
| `assignment`    | The complete policy assignment object       |

## Required Tags

The module enforces the following mandatory tags on resource groups:

- **owner**: Business owner or team responsible for the resource
- **technical-owner**: Technical contact for operational issues
- **env-type**: Environment type (must be: prod, test, or dev)
- **criticality**: Business criticality (must be: 1-critical, 2-normal, or 3-low)
- **sla**: Service Level Agreement (must be: 8-16/5, 7-18/5, or 24/7)
- **documentation**: Link or reference to documentation
- **deployed-by**: Who or what deployed the resource
- **deployment-type**: How the resource was deployed (must be: terraform, bicep, or portal)
- **app-id**: Application identifier or reference

## Policy Effects

The module creates policies with different effects:

- **Deny**: Prevents creation of non-compliant resource groups
- **Modify**: Automatically adds missing tags to resource groups
- **AuditIfNotExists**: Reports on resources missing required tags
- **DeployIfNotExists**: Used for tag inheritance from resource groups

## Remediation

The module automatically creates remediation tasks for:

1. **Tag Inheritance**: Ensures resources inherit tags from their resource groups
2. **Tag Addition**: Adds general tags to resource groups that don't have them

Remediation tasks are created for each tag specified in the `general_tag` variable.

## Prerequisites

1. **Permissions**: The deployment identity must have:
   - `Resource Policy Contributor` role at the management group level
   - `User Access Administrator` role for managed identity assignment

2. **Managed Identity** (Optional but recommended):
   - Create a user-assigned managed identity
   - Assign appropriate roles for tag modification
   - Pass the identity ID to the module

3. **Management Group**: Target management group must exist and be accessible

## Best Practices

1. **Start Small**: Begin with a limited set of general tags and expand gradually
2. **Test First**: Deploy to a test management group before production
3. **Monitor Compliance**: Use Azure Policy compliance dashboard to track progress
4. **Plan Remediation**: Consider the impact of bulk remediation on existing resources
5. **Document Standards**: Maintain clear documentation of your tagging standards
6. **Regular Review**: Periodically review and update tag requirements

## Troubleshooting

### Common Issues

1. **Permission Errors**: Ensure the deployment identity has sufficient permissions
2. **Remediation Failures**: Check that the managed identity has the correct roles
3. **Policy Conflicts**: Verify no conflicting policies exist at higher scopes
4. **Excluded Resources**: Some Azure-managed resources cannot be tagged

### Monitoring

- Use Azure Policy compliance reports to track enforcement
- Monitor remediation task status in the Azure portal
- Set up alerts for policy violations if needed

## Version Compatibility

- **Terraform**: >= 0.14
- **AzureRM Provider**: >= 3.0
- **Azure**: All regions supported

## Contributing

When modifying this module:

1. Ensure all changes are backward compatible
2. Update documentation for any new variables or outputs

## Support

For issues or questions related to this module:

1. Check the troubleshooting section above
2. Review Azure Policy documentation
3. Consult with your platform team or Azure administrators
