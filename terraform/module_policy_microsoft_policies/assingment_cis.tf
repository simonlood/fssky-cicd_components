resource "azurerm_management_group_policy_assignment" "cis2" {
  name                 = lower(replace(var.resource_names.cis2_assignment_name, " ", "-"))
  display_name         = var.resource_names.cis2_assignment_name
  description          = var.resource_names.cis2_assignment_description
  location             = var.location
  management_group_id  = var.management_group_id
  policy_definition_id = data.azurerm_policy_set_definition.cis2.id
  identity {
    type         = length(var.managed_identity_id) == 0 ? "SystemAssigned" : "UserAssigned"
    identity_ids = var.managed_identity_id
  }
  parameters = <<PARAMETERS
  {
    "effect-057ef27e-665e-4328-8ea3-04b3122bd9fb": {
      "value": "${var.enabled_cis_policies.resource_logs_in_azure_data_lake_store_should_be_enabled}"
    },
    "effect-0961003e-5a0a-4549-abde-af6a37f2724d": {
      "value": "${var.enabled_cis_policies.virtual_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources}"
    },
    "effect-0a370ff3-6cab-4e85-8995-295fd854c5b8": {
      "value": "${var.enabled_cis_policies.sql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "effect-0b60c0b2-2dc2-4e1c-b5c9-abbed971de53": {
      "value": "${var.enabled_cis_policies.key_vaults_should_have_purge_protection_enabled}"
    },
    "effect-0da106f2-4ca3-48e8-bc85-c638fe6aea8f": {
      "value": "${var.enabled_cis_policies.function_apps_should_use_managed_identity}"
    },
    "effect-0e6763cc-5078-4e64-889d-ff4d9a839047": {
      "value": "${var.enabled_cis_policies.azure_defender_for_key_vault_should_be_enabled}"
    },
    "effect-152b15f7-8e1f-4c1f-ab71-8c010ba5dbc0": {
      "value": "${var.enabled_cis_policies.key_vault_keys_should_have_an_expiration_date}"
    },
    "effect-17k78e20-9358-41c9-923c-fb736d382a12": {
      "value": "${var.enabled_cis_policies.transparent_data_encryption_on_sql_databases_should_be_enabled}"
    },
    "effect-1b7aa243-30e4-4c9e-bca8-d0d3022b634a": {
      "value": "${var.enabled_cis_policies.vulnerability_assessment_should_be_enabled_on_sql_managed_instance}"
    },
    "effect-1c988dd6-ade4-430f-a608-2a3e5b0a6d38": {
      "value": "${var.enabled_cis_policies.microsoft_defender_for_containers_should_be_enabled}"
    },
    "effect-1f314764-cb73-4fc9-b863-8eca98ac36e9": {
      "value": "${var.enabled_cis_policies.an_azure_active_directory_administrator_should_be_provisioned_for_sql_servers}"
    },
    "effect-2913021d-f2fd-4f3d-b958-22354e2bdbcb": {
      "value": "${var.enabled_cis_policies.azure_defender_for_app_service_should_be_enabled}"
    },
    "effect-2a1a9cdf-e04d-429a-8416-3bfb72a1b26f": {
      "value": "${var.enabled_cis_policies.storage_accounts_should_restrict_network_access_using_virtual_network_rules}"
    },
    "effect-2b9ad585-36bc-4615-b300-fd4435808332": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_use_managed_identity}"
    },
    "effect-308fbb08-4ab8-4e67-9b29-592e93fb94fa": {
      "value": "${var.enabled_cis_policies.azure_defender_for_storage_should_be_enabled}"
    },
    "effect-34c877ad-507e-4c82-993e-3452a6e0ad3c": {
      "value": "${var.enabled_cis_policies.storage_accounts_should_restrict_network_access}"
    },
    "effect-34f95f76-5386-4de7-b824-0d8478470c9d": {
      "value": "${var.enabled_cis_policies.resource_logs_in_logic_apps_should_be_enabled}"
    },
    "effect-383856f8-de7f-44a2-81fc-e5135b5c2aa4": {
      "value": "${var.enabled_cis_policies.resource_logs_in_iot_hub_should_be_enabled}"
    },
    "effect-399b2637-a50f-4f95-96f8-3a145476eb15": {
      "value": "${var.enabled_cis_policies.function_apps_should_require_ftps_only}"
    },
    "effect-404c3081-a854-4457-ae30-26a93ef643f9": {
      "value": "${var.enabled_cis_policies.secure_transfer_to_storage_accounts_should_be_enabled}"
    },
    "effect-428256e6-1fac-4f48-a757-df34c2b3336d": {
      "value": "${var.enabled_cis_policies.resource_logs_in_batch_accounts_should_be_enabled}"
    },
    "effect-475aae12-b88a-4572-8b36-9b712b2b3a17": {
      "value": "${var.enabled_cis_policies.auto_provisioning_of_the_log_analytics_agent_should_be_enabled_on_your_subscription}"
    },
    "effect-4d24b6d4-5e53-4a4f-a7f4-618fa573ee4b": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_require_ftps_only}"
    },
    "effect-4da35fc9-c9e7-4960-aec9-797fe7d9051d": {
      "value": "${var.enabled_cis_policies.azure_defender_for_servers_should_be_enabled}"
    },
    "effect-4f4f78b8-e367-4b10-a341-d9a4ad5cf1c7": {
      "value": "${var.enabled_cis_policies.subscriptions_should_have_a_contact_email_address_for_security_issues}"
    },
    "effect-4fa4b6c0-31ca-4c0d-b10d-24b96f62a751": {
      "value": "${var.enabled_cis_policies.preview_storage_account_public_access_should_be_disallowed}"
    },
    "effect-5345bb39-67dc-4960-a1bf-427e16b9a0bd": {
      "value": "${var.enabled_cis_policies.connection_throttling_should_be_enabled_for_postgresql_database_servers}"
    },
    "effect-5bb220d9-2698-4ee4-8404-b9c30c9df609": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_have_client_certificates_incoming_client_certificates_enabled}"
    },
    "effect-6581d072-105e-4418-827f-bd446d56421b": {
      "value": "${var.enabled_cis_policies.azure_defender_for_sql_servers_on_machines_should_be_enabled}"
    },
    "effect-6e2593d9-add6-4083-9c9b-4b7d2188c899": {
      "value": "${var.enabled_cis_policies.email_notification_for_high_severity_alerts_should_be_enabled}"
    },
    "effect-6fac406b-40ca-413b-bf8e-0bf964659c25": {
      "value": "${var.enabled_cis_policies.storage_accounts_should_use_customer_managed_key_for_encryption}"
    },
    "effect-7008174a-fd10-4ef0-817e-fc820a951d73": {
      "value": "${var.enabled_cis_policies.app_service_apps_that_use_python_should_use_the_latest_python_version}"
    },
    "effect-7261b898-8a84-4db8-9e04-18527132abb3": {
      "value": "${var.enabled_cis_policies.app_service_apps_that_use_php_should_use_the_latest_php_version}"
    },
    "effect-7fe3b40f-802b-4cdd-8bd4-fd799c948cc2": {
      "value": "${var.enabled_cis_policies.azure_defender_for_azure_sql_database_servers_should_be_enabled}"
    },
    "effect-83a214f7-d01a-484b-91a9-ed54470c9a6a": {
      "value": "${var.enabled_cis_policies.resource_logs_in_event_hub_should_be_enabled}"
    },
    "effect-89099bee-89e0-4b26-a5f4-165451757743": {
      "value": "${var.enabled_cis_policies.sql_servers_with_auditing_to_storage_account_destination_should_be_configured_with_90_days_retention_or_higher}"
    },
    "effect-8c122334-9d20-4eb8-89ea-ac9a705b74ae": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_use_latest_http_version}"
    },
    "effect-91a78b24-f231-4a8a-8da9-02c35b2b6510": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_have_resource_logs_enabled}"
    },
    "effect-95bccee9-a7f8-4bec-9ee9-62c3473701fc": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_have_authentication_enabled}"
    },
    "effect-98728c90-32c7-4049-8429-847dc0f4fe37": {
      "value": "${var.enabled_cis_policies.key_vault_secrets_should_have_an_expiration_date}"
    },
    "effect-9d0b6ea4-93e2-4578-bf2f-6bb17d22b4bc": {
      "value": "${var.enabled_cis_policies.function_apps_that_use_java_should_use_the_latest_java_version}"
    },
    "effect-a4af4a39-4135-47fb-b175-47fbdf85311d": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_only_be_accessible_over_https}"
    },
    "effect-a6fb4358-5bf4-4ad7-ba82-2cd2f41ce5e9": {
      "value": "${var.enabled_cis_policies.auditing_on_sql_server_should_be_enabled}"
    },
    "effect-abfb4388-5bf4-4ad7-ba82-2cd2f41ceae9": {
      "value": "${var.enabled_cis_policies.azure_defender_for_sql_should_be_enabled_for_unprotected_azure_sql_servers}"
    },
    "effect-abfb7388-5bf4-4ad7-ba99-2cd2f41cebb9": {
      "value": "${var.enabled_cis_policies.azure_defender_for_sql_should_be_enabled_for_unprotected_sql_managed_instances}"
    },
    "effect-ac01ad65-10e5-46df-bdd9-6b0cad13e1d2": {
      "value": "${var.enabled_cis_policies.sql_managed_instances_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "effect-b4330a05-a843-4bc8-bf9a-cacce50c67f4": {
      "value": "${var.enabled_cis_policies.resource_logs_in_search_services_should_be_enabled}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftNetwork-networkSecurityGroups-delete": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftNetwork-networkSecurityGroups-securityRules-delete": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftNetwork-networkSecurityGroups-securityRules-write": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftNetwork-networkSecurityGroups-write": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftSql-servers-firewallRules-delete": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftSql-servers-firewallRules-write": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations}"
    },
    "effect-c0e996f8-39cf-4af9-9f45-83fbde810432": {
      "value": "${var.enabled_cis_policies.only_approved_vm_extensions_should_be_installed}"
    },
    "effect-c5447c04-a4d7-4ba8-a263-c9ee321a6858-MicrosoftAuthorization-policyAssignments-delete": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_policy_operations}"
    },
    "effect-c5447c04-a4d7-4ba8-a263-c9ee321a6858-MicrosoftAuthorization-policyAssignments-write": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_policy_operations}"
    },
    "effect-c75248c1-ea1d-4a9c-8fc9-29a6aabd5da8": {
      "value": "${var.enabled_cis_policies.function_apps_should_have_authentication_enabled}"
    },
    "effect-c95c74d9-38fe-4f0d-af86-0c7d626a315c": {
      "value": "${var.enabled_cis_policies.resource_logs_in_data_lake_analytics_should_be_enabled}"
    },
    "effect-c9d007d0-c057-4772-b18c-01e546713bcd": {
      "value": "${var.enabled_cis_policies.storage_accounts_should_allow_access_from_trusted_microsoft_services}"
    },
    "effect-cf820ca0-f99e-4f3e-84fb-66e913812d21": {
      "value": "${var.enabled_cis_policies.resource_logs_in_key_vault_should_be_enabled}"
    },
    "effect-d158790f-bfb0-486c-8631-2dc6b4e8e6af": {
      "value": "${var.enabled_cis_policies.enforce_ssl_connection_should_be_enabled_for_postgresql_database_servers}"
    },
    "effect-e2c1c086-2d84-4019-bff3-c44ccd95113c": {
      "value": "${var.enabled_cis_policies.function_apps_should_use_latest_http_version}"
    },
    "effect-eaebaea7-8013-4ceb-9d14-7eb32271373c": {
      "value": "${var.enabled_cis_policies.function_apps_should_have_client_certificates_incoming_client_certificates_enabled}"
    },
    "effect-eb6f77b9-bd53-4e35-a23d-7f65d5f0e43d": {
      "value": "${var.enabled_cis_policies.log_checkpoints_should_be_enabled_for_postgresql_database_servers}"
    },
    "effect-eb6f77b9-bd53-4e35-a23d-7f65d5f0e442": {
      "value": "${var.enabled_cis_policies.log_connections_should_be_enabled_for_postgresql_database_servers}"
    },
    "effect-eb6f77b9-bd53-4e35-a23d-7f65d5f0e446": {
      "value": "${var.enabled_cis_policies.disconnections_should_be_logged_for_postgresql_database_servers}"
    },
    "effect-ef2a8f2a-b3d9-49cd-a8a8-9a3aaaf647d9": {
      "value": "${var.enabled_cis_policies.vulnerability_assessment_should_be_enabled_on_your_sql_servers}"
    },
    "effect-f0e6e85b-9b9f-4a4b-b67b-f730d42f1b0b": {
      "value": "${var.enabled_cis_policies.app_service_apps_should_use_the_latest_tls_version}"
    },
    "effect-f8d36e2f-389b-4ee4-898d-21aeb69a0f45": {
      "value": "${var.enabled_cis_policies.resource_logs_in_service_bus_should_be_enabled}"
    },
    "effect-f9be5368-9bf5-4b84-9e0a-7850da98bb46": {
      "value": "${var.enabled_cis_policies.resource_logs_in_azure_stream_analytics_should_be_enabled}"
    },
    "effect-f9d614c5-c173-4d56-95a7-b4437057d193": {
      "value": "${var.enabled_cis_policies.function_apps_should_use_the_latest_tls_version}"
    },
    "effect-fbb99e8e-e444-4da0-9ff1-75c92f5a85b2": {
      "value": "${var.enabled_cis_policies.storage_account_containing_the_container_with_activity_logs_must_be_encrypted_with_byok}"
    },
    "approvedExtensions-c0e996f8-39cf-4af9-9f45-83fbde810432": {
      "value": ${jsonencode(var.cis_approved_vm_extensions)}
    },
    "audit_effect-a6abeaec-4d90-4a02-805f-6b26c4d3fbe9": {
      "value": "${var.enabled_cis_policies.azure_key_vaults_should_use_private_link}"
    },
    "effect-0a9fbe0d-c5c4-4da8-87d8-f4fd77338835": {
      "value": "${var.enabled_cis_policies.azure_defender_for_open_source_relational_databases_should_be_enabled}"
    },
    "effect-12d4fa5e-1f9f-4c21-97a9-b99b3c6611b5": {
      "value": "${var.enabled_cis_policies.azure_key_vault_should_use_rbac_permission_model}"
    },
    "effect-1b8ca024-1d5c-4dec-8995-b1a932b41780": {
      "value": "${var.enabled_cis_policies.public_network_access_on_azure_sql_database_should_be_disabled}"
    },
    "effect-1e66c121-a66a-4b1f-9b83-0fd99bf0fc2d": {
      "value": "${var.enabled_cis_policies.key_vaults_should_have_soft_delete_enabled	}"
    },
    "effect-22730e10-96f6-4aac-ad84-9383d35b5917": {
      "value": "${var.enabled_cis_policies.management_ports_should_be_closed_on_your_virtual_machines}"
    },
    "effect-24fba194-95d6-48c0-aea7-f65bf859c598": {
      "value": "${var.enabled_cis_policies.infrastructure_encryption_should_be_enabled_for_azure_database_for_postgreaql_servers}"
    },
    "effect-27960feb-a23c-4577-8d36-ef8b5f35e0be": {
      "value": "${var.enabled_cis_policies.all_flow_log_resources_should_be_in_enabled_state}"
    },
    "effect-3b980d31-7904-4bb7-8575-5665739a8052": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_security_operations}"
    },
    "effect-4733ea7b-a883-42fe-8cac-97454c2a9e4a": {
      "value": "${var.enabled_cis_policies.atorage_accounts_should_have_infrastructure_encryption}"
    },
    "effect-4c3c6c5f-0d47-4402-99b8-aa543dd8bcee": {
      "value": "${var.enabled_cis_policies.audit_flow_logs_configuration_for_every_virtual_network}"
    },
    "effect-5450f5bd-9c72-4390-a9c4-a7aba4edfdd2": {
      "value": "${var.enabled_cis_policies.cosmos_db_database_accounts_should_have_local_authentication_methods_disabled}"
    },
    "effect-58440f8a-10c5-4151-bdce-dfbaad4a20b7": {
      "value": "${var.enabled_cis_policies.cosmosdb_accounts_should_use_private_link}"
    },
    "effect-5e1de0e3-42cb-4ebc-a86d-61d0c619ca48": {
      "value": "${var.enabled_cis_policies.public_network_access_should_be_disabled_for_postgresql_flexible_servers}"
    },
    "effect-6edd7eda-6dd8-40f7-810d-67160c639cd9": {
      "value": "${var.enabled_cis_policies.storage_accounts_should_use_private_link}"
    },
    "effect-862e97cf-49fc-4a5c-9de4-40d4e2e7c8eb": {
      "value": "${var.enabled_cis_policies.azure_cosmos_db_accounts_should_have_firewall_rules}"
    },
    "effect-9c014953-ef68-4a98-82af-fd0f6b2306c8": {
      "value": "${var.enabled_cis_policies.app_service_app_slots_that_use_python_should_use_a_specified_python_version}"
    },
    "effect-a451c1ef-c6ca-483d-87ed-f49761e3ffb5": {
      "value": "${var.enabled_cis_policies.audit_usage_of_custom_rbac_roles}"
    },
    "effect-adbe85b5-83e6-4350-ab58-bf3a4f736e5e": {
      "value": "${var.enabled_cis_policies.microsoft_defender_for_azure_cosmos_db_should_be_enabled}"
    },
    "effect-b52376f7-9612-48a1-81cd-1ffe4b61032c": {
      "value": "${var.enabled_cis_policies.public_network_access_should_be_disabled_for_postgresql_servers}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftClassicNetwork-networkSecurityGroups-delete": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations_groups_delete}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftClassicNetwork-networkSecurityGroups-securityRules-delete": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations_rules_delete}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftClassicNetwork-networkSecurityGroups-securityRules-write": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations_rules_write}"
    },
    "effect-b954148f-4c11-4c38-8221-be76711e194a-MicrosoftClassicNetwork-networkSecurityGroups-write": {
      "value": "${var.enabled_cis_policies.an_activity_log_alert_should_exist_for_specific_administrative_operations_groups_write}"
    },
    "effect-bd876905-5b84-4f73-ab2d-2e7a7c4568d9": {
      "value": "${var.enabled_cis_policies.machines_should_be_configured_to_periodically_check_for_missing_system_updates}"
    },
    "effect-bdc59948-5574-49b3-bb91-76b7c986428d": {
      "value": "${var.enabled_cis_policies.azure_defender_for_dns_should_be_enabled}"
    },
    "effect-c251913d-7d24-4958-af87-478ed3b9ba41": {
      "value": "${var.enabled_cis_policies.flow_logs_should_be_configured_for_every_network_security_group}"
    },
    "effect-c3d20c29-b36d-48fe-808b-99a87530ad99": {
      "value": "${var.enabled_cis_policies.azure_defender_for_resource_manager_should_be_enabled}"
    },
    "effect-ca91455f-eace-4f96-be59-e6e2c35b4816": {
      "value": "${var.enabled_cis_policies.managed_disks_should_be_double_encrypted_with_both_platform_managed_and_customer_managed_keys}"
    },
    "effect-d8cf8476-a2ec-4916-896e-992351803c44": {
      "value": "${var.enabled_cis_policies.keys_should_have_a_rotation_policy_ensuring_that_their_rotation_is_scheduled_within_the_specified_number_of_days_after_creation}"
    },
    "effect-e1d1b522-02b0-4d18-a04f-5ab62d20445f": {
      "value": "${var.enabled_cis_policies.function_app_slots_that_use_java_should_use_a_specified_java_version}"
    },
    "effect-f466b2a6-823d-470d-8ea5-b031e72d79ae": {
      "value": "${var.enabled_cis_policies.app_service_app_slots_that_use_php_should_use_a_specified_php_version}"
    },
    "effect-fe83a0eb-a853-422d-aac2-1bffd182c5d0": {
      "value": "${var.enabled_cis_policies.storage_accounts_should_have_the_specified_minimum_tls_version}"
    },
    "effect-feedbf84-6b99-488c-acc2-71c829aa5ffc": {
      "value": "${var.enabled_cis_policies.sql_databases_should_have_vulnerability_findings_resolved}"
    },
    "LinuxJavaVersion": {
      "value": "${var.enabled_cis_policies.function_app_slots_that_use_java_should_use_a_specified_java_version_the_number}"
    },
    "LinuxPHPVersion": {
      "value": "${var.enabled_cis_policies.app_service_app_slots_that_use_php_should_use_a_specified_php_version_the_number}"
    },
    "LinuxPythonVersion": {
      "value": "${var.enabled_cis_policies.app_service_app_slots_that_use_python_should_use_a_specified_python_version_the_number}"
    },
    "maximumDaysToRotate-d8cf8476-a2ec-4916-896e-992351803c44": {
      "value": ${var.enabled_cis_policies.keys_should_have_a_rotation_policy_ensuring_that_their_rotation_is_scheduled_within_the_specified_number_of_days_after_creation_the_number}
    }
  }
  PARAMETERS
}
