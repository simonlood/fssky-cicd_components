resource "azurerm_policy_definition" "audit_storage_account_soft_delete" {
  name                = lower(replace(var.resource_names.security_audit_storage_account_soft_delete_name, " ", "-"))
  management_group_id = data.azurerm_management_group.target.id
  policy_type         = "Custom"
  mode                = "All"
  display_name        = var.resource_names.security_audit_storage_account_soft_delete_name
  description         = var.resource_names.security_audit_storage_account_soft_delete_description
  metadata            = <<METADATA
    {
    "category": "security"
    }
METADATA
  policy_rule         = <<POLICY_RULE
  {
    "if": {
        "field": "type",
        "equals": "Microsoft.Storage/storageAccounts"
    },
    "then": {
        "effect": "[parameters('effect')]",
        "details": {
            "type": "Microsoft.Storage/storageAccounts/blobServices",
            "roleDefinitionIds": [
                "/providers/microsoft.authorization/roleDefinitions/b24988ac-6180-42a0-ab88-20f7382dd24c"
            ],
            "existenceCondition": {
                "field": "Microsoft.Storage/storageAccounts/blobServices/deleteRetentionPolicy.enabled",
                "equals": "true"
            }
        }
    }
  }
POLICY_RULE

  parameters = <<PARAMETERS
  {
    "effect": {
      "type": "String",
      "metadata": {
        "displayName": "Effect",
        "description": "Enable or disable the execution of the policy"
      },
      "allowedValues": [
        "AuditIfNotExists",
        "Disabled"
      ],
      "defaultValue": "AuditIfNotExists"
    }     
  }
PARAMETERS
}
