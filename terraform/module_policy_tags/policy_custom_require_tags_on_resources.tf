# resource "azurerm_policy_definition" "data_sensitivity_tags" {
#   name                = lower(replace(var.resource_names.tags_data_sensitivity_name, " ", "-"))
#   management_group_id = var.management_group_id
#   policy_type         = "Custom"
#   mode                = "Indexed"
#   display_name        = var.resource_names.tags_data_sensitivity_name
#   description         = var.resource_names.tags_data_sensitivity_description

#   metadata = <<METADATA
#     {
#     "category": "tags"
#     }

# METADATA

#   policy_rule = <<POLICY_RULE
#     {
#       "if": {
#         "allOf": [
#           {
#             "field": "type",
#             "in": [ 
#                     "Microsoft.Storage/storageAccounts", 
#                     "Microsoft.Storage/storageAccounts/blobServices",
#                     "Microsoft.Storage/storageAccounts/fileServices",
#                     "Microsoft.Storage/storageAccounts/tableServices",
#                     "Microsoft.Storage/storageAccounts/queueServices",
#                     "Microsoft.Sql/servers/databases",
#                     "Microsoft.Sql/managedInstances/databases",
#                     "Microsoft.DBforPostgreSQL/servers",
#                     "Microsoft.DBforPostgreSQL/serversv2",
#                     "Microsoft.DBforPostgreSQL/flexibleServers",
#                     "Microsoft.DBforMariaDB/servers",
#                     "Microsoft.DBforMariaDB/flexibleServers",
#                     "Microsoft.DBforMySQL/servers",
#                     "Microsoft.Cache/Redis",
#                     "Microsoft.Cache/redisEnterprise",
#                     "Microsoft.AnalysisServices/servers",
#                     "Microsoft.DataLakeStore/accounts",
#                     "Microsoft.DataShare/accounts",
#                     "Microsoft.DocumentDB/databaseAccounts",
#                     "Microsoft.Synapse/workspaces/sqlDatabases"
#                     ]
#           },
#           {              
#             "anyOf" : [
#               {
#                 "field": "tags.data-sensitivity",
#                 "exists": "false"
#               },
#               {
#                 "field": "tags.data-sensitivity",
#                 "notIn": ["general", "confidential", "strictly-confidential", "public"]
#               }                                                                                        
#             ]
#           }
#         ]
#       },
#       "then": {
#         "effect": "[parameters('effect')]"
#       }
#     }
#   POLICY_RULE

#   parameters = <<PARAMETERS
#     {
#       "effect": {
#         "type": "String",
#         "metadata": {
#           "displayName": "Effect",
#           "description": "Enable or disable the execution of the policy"
#         },
#         "allowedValues": [
#           "Audit",
#           "Deny",
#           "Disabled"
#         ],
#         "defaultValue": "Deny"
#       }      
#     }
#   PARAMETERS
# }
