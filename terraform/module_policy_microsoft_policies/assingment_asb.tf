resource "azurerm_management_group_policy_assignment" "asb" {
  name                 = lower(replace(var.resource_names.asb_assignment_name, " ", "-"))
  display_name         = var.resource_names.asb_assignment_name
  description          = var.resource_names.asb_assignment_description
  location             = var.location
  management_group_id  = var.management_group_id
  policy_definition_id = data.azurerm_policy_set_definition.asb.id
  identity {
    type         = length(var.managed_identity_id) == 0 ? "SystemAssigned" : "UserAssigned"
    identity_ids = var.managed_identity_id
  }
  parameters = <<PARAMETERS
  {
    "certificatesValidityPeriodMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_certificates_should_have_the_specified_maximum_validity_period}"
    },
    "secretsExpirationSetEffect": {
      "value": "${var.enabled_asb_policies.key_vault_secrets_should_have_an_expiration_date}"
    },
    "keysExpirationSetEffect": {
      "value": "${var.enabled_asb_policies.key_vault_keys_should_have_an_expiration_date}"
    },
    "disableUnrestrictedNetworkToStorageAccountMonitoringEffect": {
      "value": "${var.enabled_asb_policies.storage_accounts_should_restrict_network_access}"
    },
    "useRbacRulesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.audit_usage_of_custom_rbac_roles}"
    },
    "secureTransferToStorageAccountMonitoringEffect": {
      "value": "${var.enabled_asb_policies.secure_transfer_to_storage_accounts_should_be_enabled}"
    },
    "clusterProtectionLevelInServiceFabricMonitoringEffect": {
      "value": "${var.enabled_asb_policies.service_fabric_clusters_should_have_the_clusterprotectionlevel_property_set_to_encryptandsign}"
    },
    "aadAuthenticationInServiceFabricMonitoringEffect": {
      "value": "${var.enabled_asb_policies.service_fabric_clusters_should_only_use_azure_active_directory_for_client_authentication}"
    },
    "diagnosticsLogsInRedisCacheMonitoringEffect": {
      "value": "${var.enabled_asb_policies.only_secure_connections_to_your_azure_cache_for_redis_should_be_enabled}"
    },
    "classicStorageAccountsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.storage_accounts_should_be_migrated_to_new_azure_resource_manager_resources}"
    },
    "classicComputeVMsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.virtual_machines_should_be_migrated_to_new_azure_resource_manager_resources}"
    },
    "encryptionOfAutomationAccountMonitoringEffect": {
      "value": "${var.enabled_asb_policies.automation_account_variables_should_be_encrypted}"
    },
    "systemUpdatesAutoAssessmentModeEffect": {
      "value": "${var.enabled_asb_policies.preview_machines_should_be_configured_to_periodically_check_for_missing_system_updates}"
    },
    "functionAppEnforceHttpsMonitoringEffectV2": {
      "value": "${var.enabled_asb_policies.function_apps_should_only_be_accessible_over_https}"
    },
    "webAppEnforceHttpsMonitoringEffectV2": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_only_be_accessible_over_https}"
    },
    "arcEnabledSqlServerDefenderStatusEffect": {
      "value": "${var.enabled_asb_policies.microsoft_defender_for_sql_status_should_be_protected_for_arc_enabled_sql_servers}"
    },
    "kubernetesServiceRbacEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.role_based_access_control_rbac_should_be_used_on_kubernetes_services}"
    },
    "kubernetesServiceAuthorizedIPRangesEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.authorized_ip_ranges_should_be_defined_on_kubernetes_services}"
    },
    "ensureServerTDEIsEncryptedWithYourOwnKeyWithDenyMonitoringEffect": {
      "value": "${var.enabled_asb_policies.sql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "ensureManagedInstanceTDEIsEncryptedWithYourOwnKeyWithDenyMonitoringEffect": {
      "value": "${var.enabled_asb_policies.sql_managed_instances_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "azurePolicyAddonStatusEffect": {
      "value": "${var.enabled_asb_policies.azure_policy_add_on_for_kubernetes_service_aks_should_be_installed_and_enabled_on_your_clusters}"
    },
    "BlockVulnerableImagesInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.preview_kubernetes_clusters_should_gate_deployment_of_vulnerable_images}"
    },
    "MustRunAsNonRootNamespaceEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_pods_and_containers_should_only_run_with_approved_user_and_group_ids}"
    },
    "azureKubernetesServiceClustersShouldHaveSecurityProfileEnabled": {
      "value": "${var.enabled_asb_policies.azure_kubernetes_service_clusters_should_have_defender_profile_enabled}"
    },
    "NoPrivilegeEscalationInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_clusters_should_not_allow_container_privilege_escalation}"
    },
    "NoSharingSensitiveHostNamespacesInKubernetesEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_containers_should_not_share_host_process_id_or_host_ipc_namespace}"
    },
    "ReadOnlyRootFileSystemInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_containers_should_run_with_a_read_only_root_file_system}"
    },
    "AllowedCapabilitiesInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_containers_should_only_use_allowed_capabilities}"
    },
    "AllowedAppArmorProfilesInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_containers_should_only_use_allowed_apparmor_profiles}"
    },
    "AllowedHostNetworkingAndPortsInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_pods_should_only_use_approved_host_network_and_port_range}"
    },
    "AllowedHostPathVolumesInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_pod_hostpath_volumes_should_only_use_allowed_host_paths}"
    },
    "disallowPublicBlobAccessEffect": {
      "value": "${var.enabled_asb_policies.preview_storage_account_public_access_should_be_disallowed}"
    },
    "georedundantBackupShouldBeEnabledForAzureDatabaseForMariadbMonitoringEffect": {
      "value": "${var.enabled_asb_policies.geo_redundant_backup_should_be_enabled_for_azure_database_for_mariadb}"
    },
    "georedundantBackupShouldBeEnabledForAzureDatabaseForPostgresqlMonitoringEffect": {
      "value": "${var.enabled_asb_policies.geo_redundant_backup_should_be_enabled_for_azure_database_for_postgresql}"
    },
    "ensureWEBAppHasClientCertificatesIncomingClientCertificatesSetToOnMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_have_client_certificates_incoming_client_certificates_enabled}"
    },
    "georedundantBackupShouldBeEnabledForAzureDatabaseForMysqlMonitoringEffect": {
      "value": "${var.enabled_asb_policies.geo_redundant_backup_should_be_enabled_for_azure_database_for_mysql}"
    },
    "enforceSSLConnectionShouldBeEnabledForPostgresqlDatabaseServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.enforce_ssl_connection_should_be_enabled_for_postgresql_database_servers}"
    },
    "enforceSSLConnectionShouldBeEnabledForMysqlDatabaseServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.enforce_ssl_connection_should_be_enabled_for_mysql_database_servers}"
    },
    "functionAppsShouldHaveClientCertificatesEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_should_have_client_certificates_incoming_client_certificates_enabled}"
    },
    "cognitiveServicesAccountsShouldEnableDataEncryptionWithACustomerManagedKeyMonitoringEffect": {
      "value": "${var.enabled_asb_policies.cognitive_services_accounts_should_enable_data_encryption_with_a_customer_managed_key}"
    },
    "azureCosmosDbAccountsShouldUseCustomerManagedKeysToEncryptDataAtRestMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_cosmos_db_accounts_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "azureCosmosDbAccountsShouldHaveLocalAuthenticationMethodsDisabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.cosmos_db_database_accounts_should_have_local_authentication_methods_disabled}"
    },
    "keyVaultsShouldHavePurgeProtectionEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.key_vaults_should_have_purge_protection_enabled}"
    },
    "keyVaultsShouldHaveSoftDeleteEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.key_vaults_should_have_soft_delete_enabled}"
    },
    "storageAccountsShouldUseCustomerManagedKeyForEncryptionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.storage_accounts_should_use_customer_managed_key_for_encryption}"
    },
    "storageAccountsShouldRestrictNetworkAccessUsingVirtualNetworkRulesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.storage_accounts_should_restrict_network_access_using_virtual_network_rules}"
    },
    "containerRegistriesShouldBeEncryptedWithACustomerManagedKeyMonitoringEffect": {
      "value": "${var.enabled_asb_policies.container_registries_should_be_encrypted_with_a_customer_managed_key}"
    },
    "containerRegistriesShouldNotAllowUnrestrictedNetworkAccessMonitoringEffect": {
      "value": "${var.enabled_asb_policies.container_registries_should_not_allow_unrestricted_network_access}"
    },
    "containerRegistriesShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.container_registries_should_use_private_link}"
    },
    "azureEventGridDomainsShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_event_grid_domains_should_use_private_link}"
    },
    "azureEventGridTopicsShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_event_grid_topics_should_use_private_link}"
    },
    "azureSignalRServiceShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_signalr_service_should_use_private_link}"
    },
    "azureMachineLearningWorkspacesShouldBeEncryptedWithACustomerManagedKeyMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_machine_learning_workspaces_should_be_encrypted_with_a_customer_managed_key}"
    },
    "azureMachineLearningWorkspacesShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_machine_learning_workspaces_should_use_private_link}"
    },
    "webApplicationFirewallShouldBeEnabledForAzureFrontDoorServiceServiceMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_web_application_firewall_should_be_enabled_for_azure_front_door_entry_points}"
    },
    "webApplicationFirewallShouldBeEnabledForApplicationGatewayMonitoringEffect": {
      "value": "${var.enabled_asb_policies.web_application_firewall_waf_should_be_enabled_for_application_gateway}"
    },
    "publicNetworkAccessShouldBeDisabledForMariaDbServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.public_network_access_should_be_disabled_for_mariadb_servers}"
    },
    "publicNetworkAccessShouldBeDisabledForMySqlServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.public_network_access_should_be_disabled_for_mysql_servers}"
    },
    "publicNetworkAccessShouldBeDisabledForPostgreSqlServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.public_network_access_should_be_disabled_for_postgresql_servers}"
    },
    "vmImageBuilderTemplatesShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.vm_image_builder_templates_should_use_private_link}"
    },
    "firewallShouldBeEnabledOnKeyVaultMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_key_vault_should_have_firewall_enabled}"
    },
    "privateEndpointShouldBeConfiguredForKeyVaultMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_private_endpoint_should_be_configured_for_key_vault}"
    },
    "azureSpringCloudShouldUseNetworkInjectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_spring_cloud_should_use_network_injection}"
    },
    "privateEndpointConnectionsOnAzureSQLDatabaseShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.private_endpoint_connections_on_azure_sql_database_should_be_enabled}"
    },
    "publicNetworkAccessOnAzureSQLDatabaseShouldBeDisabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.public_network_access_on_azure_sql_database_should_be_disabled}"
    },
    "cognitiveServicesAccountsShouldRestrictNetworkAccessMonitoringEffect": {
      "value": "${var.enabled_asb_policies.cognitive_services_accounts_should_restrict_network_access}"
    },
    "publicNetworkAccessShouldBeDisabledForCognitiveServicesAccountsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.cognitive_services_accounts_should_disable_public_network_access}"
    },
    "aPIManagementServicesShouldUseAVirtualNetworkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.api_management_services_should_use_a_virtual_network}"
    },
    "KubernetesClustersShouldNotUseTheDefaultNamespaceMonitoringEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_clusters_should_not_use_the_default_namespace}"
    },
    "KubernetesClustersShouldDisableAutomountingAPICredentialsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_clusters_should_disable_automounting_api_credentials}"
    },
    "KubernetesClustersShouldNotGrantCAPSYSADMINSecurityCapabilitiesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_clusters_should_not_grant_cap_sys_admin_security_capabilities}"
    },
    "VtpmShouldBeEnabledOnSupportedVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_vtpm_should_be_enabled_on_supported_virtual_machines}"
    },
    "SecureBootShouldBeEnabledOnSupportedWindowsVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_secure_boot_should_be_enabled_on_supported_windows_virtual_machines}"
    },
    "installLogAnalyticsAgentOnVmMonitoringEffect": {
      "value": "${var.enabled_asb_policies.log_analytics_agent_should_be_installed_on_your_virtual_machine_for_azure_security_center_monitoring}"
    },
    "installLogAnalyticsAgentOnVmssMonitoringEffect": {
      "value": "${var.enabled_asb_policies.log_analytics_agent_should_be_installed_on_your_virtual_machine_scale_sets_for_azure_security_center_monitoring}"
    },
    "vmssOsVulnerabilitiesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.vulnerabilities_in_security_configuration_on_your_virtual_machine_scale_sets_should_be_remediated}"
    },
    "vmssEndpointProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.endpoint_protection_solution_should_be_installed_on_virtual_machine_scale_sets}"
    },
    "vmssSystemUpdatesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.system_updates_on_virtual_machine_scale_sets_should_be_installed}"
    },
    "azurePolicyforWindowsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.guest_configuration_extension_should_be_installed_on_your_machines}"
    },
    "gcExtOnVMWithNoSAMIMonitoringEffect": {
      "value": "${var.enabled_asb_policies.virtual_machines_guest_configuration_extension_should_be_deployed_with_system_assigned_managed_identity}"
    },
    "windowsDefenderExploitGuardMonitoringEffect": {
      "value": "${var.enabled_asb_policies.windows_defender_exploit_guard_should_be_enabled_on_your_machines}"
    },
    "windowsGuestConfigBaselinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.windows_machines_should_meet_requirements_of_the_azure_compute_security_baseline}"
    },
    "linuxGuestConfigBaselinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.linux_machines_should_meet_requirements_for_the_azure_compute_security_baseline}"
    },
    "diagnosticsLogsInIoTHubMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_iot_hub_should_be_enabled}"
    },
    "diagnosticsLogsInServiceFabricMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_virtual_machine_scale_sets_should_be_enabled}"
    },
    "diagnosticsLogsInStreamAnalyticsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_azure_stream_analytics_should_be_enabled}"
    },
    "aadAuthenticationInSqlServerMonitoringEffect": {
      "value": "${var.enabled_asb_policies.an_azure_active_directory_administrator_should_be_provisioned_for_sql_servers}"
    },
    "diagnosticsLogsInServiceBusMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_service_bus_should_be_enabled}"
    },
    "diagnosticsLogsInSearchServiceMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_search_services_should_be_enabled}"
    },
    "diagnosticsLogsInLogicAppsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_logic_apps_should_be_enabled}"
    },
    "diagnosticsLogsInKeyVaultMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_key_vault_should_be_enabled}"
    },
    "diagnosticsLogsInEventHubMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_event_hub_should_be_enabled}"
    },
    "diagnosticsLogsInDataLakeStoreMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_azure_data_lake_store_should_be_enabled}"
    },
    "diagnosticsLogsInDataLakeAnalyticsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_data_lake_analytics_should_be_enabled}"
    },
    "diagnosticsLogsInBatchAccountMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_batch_accounts_should_be_enabled}"
    },
    "sqlDbEncryptionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.transparent_data_encryption_on_sql_databases_should_be_enabled}"
    },
    "sqlServerAuditingMonitoringEffect": {
      "value": "${var.enabled_asb_policies.auditing_on_sql_server_should_be_enabled}"
    },
    "systemUpdatesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.system_updates_should_be_installed_on_your_machines}"
    },
    "systemUpdatesV2MonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_system_updates_should_be_installed_on_your_machines_powered_by_update_center}"
    },
    "jitNetworkAccessMonitoringEffect": {
      "value": "${var.enabled_asb_policies.management_ports_of_virtual_machines_should_be_protected_with_just_in_time_network_access_control}"
    },
    "adaptiveApplicationControlsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.adaptive_application_controls_for_defining_safe_applications_should_be_enabled_on_your_machines}"
    },
    "adaptiveApplicationControlsUpdateMonitoringEffect": {
      "value": "${var.enabled_asb_policies.allowlist_rules_in_your_adaptive_application_control_policy_should_be_updated}"
    },
    "networkSecurityGroupsOnSubnetsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.subnets_should_be_associated_with_a_network_security_group}"
    },
    "networkSecurityGroupsOnVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.internet_facing_virtual_machines_should_be_protected_with_network_security_groups}"
    },
    "networkSecurityGroupsOnInternalVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.non_internet_facing_virtual_machines_should_be_protected_with_network_security_groups}"
    },
    "systemConfigurationsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.vulnerabilities_in_security_configuration_on_your_machines_should_be_remediated}"
    },
    "endpointProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.monitor_missing_endpoint_protection_in_azure_security_center}"
    },
    "diskEncryptionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.virtual_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources}"
    },
    "serverVulnerabilityAssessmentEffect": {
      "value": "${var.enabled_asb_policies.a_vulnerability_assessment_solution_should_be_enabled_on_your_virtual_machines}"
    },
    "nextGenerationFirewallMonitoringEffect": {
      "value": "${var.enabled_asb_policies.all_network_ports_should_be_restricted_on_network_security_groups_associated_to_your_virtual_machine}"
    },
    "sqlDbVulnerabilityAssesmentMonitoringEffect": {
      "value": "${var.enabled_asb_policies.sql_databases_should_have_vulnerability_findings_resolved}"
    },
    "serverSqlDbVulnerabilityAssesmentMonitoringEffect": {
      "value": "${var.enabled_asb_policies.sql_servers_on_machines_should_have_vulnerability_findings_resolved}"
    },
    "identityDesignateLessThanOwnersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.a_maximum_of_3_owners_should_be_designated_for_your_subscription}"
    },
    "identityDesignateMoreThanOneOwnerMonitoringEffect": {
      "value": "${var.enabled_asb_policies.there_should_be_more_than_one_owner_assigned_to_your_subscription}"
    },
    "identityEnableMFAForOwnerPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.mfa_should_be_enabled_on_accounts_with_owner_permissions_on_your_subscription}"
    },
    "identityEnableMFAForOwnerPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.accounts_with_owner_permissions_on_azure_resources_should_be_mfa_enabled}"
    },
    "identityEnableMFAForWritePermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.mfa_should_be_enabled_for_accounts_with_write_permissions_on_your_subscription}"
    },
    "identityEnableMFAForWritePermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.accounts_with_write_permissions_on_azure_resources_should_be_mfa_enabled}"
    },
    "identityEnableMFAForReadPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.mfa_should_be_enabled_on_accounts_with_read_permissions_on_your_subscription}"
    },
    "identityEnableMFAForReadPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.accounts_with_read_permissions_on_azure_resources_should_be_mfa_enabled}"
    },
    "identityRemoveDeprecatedAccountWithOwnerPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.deprecated_accounts_with_owner_permissions_should_be_removed_from_your_subscription}"
    },
    "identityRemoveDeprecatedAccountWithOwnerPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.blocked_accounts_with_owner_permissions_on_azure_resources_should_be_removed}"
    },
    "identityRemoveDeprecatedAccountMonitoringEffect": {
      "value": "${var.enabled_asb_policies.deprecated_accounts_should_be_removed_from_your_subscription}"
    },
    "identityRemoveDeprecatedAccountMonitoringEffect": {
      "value": "${var.enabled_asb_policies.blocked_accounts_with_read_and_write_permissions_on_azure_resources_should_be_removed}"
    },
    "identityRemoveExternalAccountWithOwnerPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.external_accounts_with_owner_permissions_should_be_removed_from_your_subscription}"
    },
    "identityRemoveExternalAccountWithOwnerPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.guest_accounts_with_owner_permissions_on_azure_resources_should_be_removed}"
    },
    "identityRemoveExternalAccountWithWritePermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.external_accounts_with_write_permissions_should_be_removed_from_your_subscription}"
    },
    "identityRemoveExternalAccountWithWritePermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.guest_accounts_with_write_permissions_on_azure_resources_should_be_removed}"
    },
    "identityRemoveExternalAccountWithReadPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.external_accounts_with_read_permissions_should_be_removed_from_your_subscription}"
    },
    "identityRemoveExternalAccountWithReadPermissionsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.guest_accounts_with_read_permissions_on_azure_resources_should_be_removed}"
    },
    "functionAppDisableRemoteDebuggingMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_should_have_remote_debugging_turned_off}"
    },
    "webAppDisableRemoteDebuggingMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_have_remote_debugging_turned_off}"
    },
    "functionAppRestrictCORSAccessMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_should_not_have_cors_configured_to_allow_every_resource_to_access_your_apps}"
    },
    "webAppRestrictCORSAccessMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_not_have_cors_configured_to_allow_every_resource_to_access_your_apps}"
    },
    "vnetEnableDDoSProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_ddos_protection_standard_should_be_enabled}"
    },
    "sqlServerAdvancedDataSecurityMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_sql_should_be_enabled_for_unprotected_azure_sql_servers}"
    },
    "sqlManagedInstanceAdvancedDataSecurityMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_sql_should_be_enabled_for_unprotected_sql_managed_instances}"
    },
    "vulnerabilityAssessmentOnServerMonitoringEffect": {
      "value": "${var.enabled_asb_policies.vulnerability_assessment_should_be_enabled_on_your_sql_servers}"
    },
    "vulnerabilityAssessmentOnManagedInstanceMonitoringEffect": {
      "value": "${var.enabled_asb_policies.vulnerability_assessment_should_be_enabled_on_sql_managed_instance}"
    },
    "adaptiveNetworkHardeningsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.adaptive_network_hardening_recommendations_should_be_applied_on_internet_facing_virtual_machines}"
    },
    "restrictAccessToManagementPortsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.management_ports_should_be_closed_on_your_virtual_machines}"
    },
    "disableIPForwardingMonitoringEffect": {
      "value": "${var.enabled_asb_policies.ip_forwarding_on_your_virtual_machine_should_be_disabled}"
    },
    "containerBenchmarkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.vulnerabilities_in_container_security_configurations_should_be_remediated}"
    },
    "ASCDependencyAgentAuditWindowsEffect": {
      "value": "${var.enabled_asb_policies.preview_network_traffic_data_collection_agent_should_be_installed_on_windows_virtual_machines}"
    },
    "ASCDependencyAgentAuditLinuxEffect": {
      "value": "${var.enabled_asb_policies.preview_network_traffic_data_collection_agent_should_be_installed_on_linux_virtual_machines}"
    },
    "AzureFirewallEffect": {
      "value": "${var.enabled_asb_policies.preview_all_internet_traffic_should_be_routed_via_your_deployed_azure_firewall}"
    },
    "ArcWindowsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_log_analytics_extension_should_be_installed_on_your_windows_azure_arc_machines}"
    },
    "ArcLinuxMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_log_analytics_extension_should_be_installed_on_your_linux_azure_arc_machines}"
    },
    "ArcWindowsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.windows_machines_should_have_log_analytics_agent_installed_on_azure_arc}"
    },
    "ArcLinuxMonitoringEffect": {
      "value": "${var.enabled_asb_policies.linux_machines_should_have_log_analytics_agent_installed_on_azure_arc}"
    },
    "keyVaultsAdvancedDataSecurityMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_key_vault_should_be_enabled}"
    },
    "sqlServersAdvancedDataSecurityMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_azure_sql_database_servers_should_be_enabled}"
    },
    "sqlServersVirtualMachinesAdvancedDataSecurityMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_sql_servers_on_machines_should_be_enabled}"
    },
    "storageAccountsAdvancedDataSecurityMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_storage_should_be_enabled}"
    },
    "appServicesAdvancedThreatProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_app_service_should_be_enabled}"
    },
    "containersAdvancedThreatProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.microsoft_defender_for_containers_should_be_enabled}"
    },
    "virtualMachinesAdvancedThreatProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_servers_should_be_enabled}"
    },
    "arcEnabledKubernetesClustersShouldHaveAzurePolicyExtensionInstalledEffect": {
      "value": "${var.enabled_asb_policies.preview_azure_arc_enabled_kubernetes_clusters_should_have_the_azure_policy_extension_installed}"
    },
    "arcEnabledKubernetesClustersShouldHaveAzureDefendersExtensionInstalled": {
      "value": "${var.enabled_asb_policies.preview_azure_arc_enabled_kubernetes_clusters_should_have_microsoft_defender_for_cloud_extension_installed}"
    },
    "containerRegistryVulnerabilityAssessmentEffect": {
      "value": "${var.enabled_asb_policies.container_registry_images_should_have_vulnerability_findings_resolved}"
    },
    "kubernetesRunningImagesVulnerabilityAssessmentEffect": {
      "value": "${var.enabled_asb_policies.running_container_images_should_have_vulnerability_findings_resolved}"
    },
    "azureBackupShouldBeEnabledForVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_backup_should_be_enabled_for_virtual_machines}"
    },
    "managedIdentityShouldBeUsedInYourFunctionAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_should_use_managed_identity}"
    },
    "managedIdentityShouldBeUsedInYourWebAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_use_managed_identity}"
    },
    "diagnosticLogsInAppServicesShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_have_resource_logs_enabled}"
    },
    "latestTLSVersionShouldBeUsedInYourWebAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_use_the_latest_tls_version}"
    },
    "latestTLSVersionShouldBeUsedInYourFunctionAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_should_use_the_latest_tls_version}"
    },
    "ensureThatPHPVersionIsTheLatestIfUsedAsAPartOfTheWEBAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_that_use_php_should_use_the_latest_php_version}"
    },
    "ensureThatJavaVersionIsTheLatestIfUsedAsAPartOfTheWebAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_that_use_java_should_use_the_latest_java_version}"
    },
    "ensureThatJavaVersionIsTheLatestIfUsedAsAPartOfTheFunctionAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_that_use_java_should_use_the_latest_java_version}"
    },
    "ensureThatPythonVersionIsTheLatestIfUsedAsAPartOfTheWebAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_that_use_python_should_use_the_latest_python_version}"
    },
    "ensureThatPythonVersionIsTheLatestIfUsedAsAPartOfTheFunctionAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_that_use_python_should_use_the_latest_python_version}"
    },
    "privateEndpointShouldBeEnabledForPostgresqlServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.private_endpoint_should_be_enabled_for_postgresql_servers}"
    },
    "privateEndpointShouldBeEnabledForMariadbServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.private_endpoint_should_be_enabled_for_mariadb_servers}"
    },
    "privateEndpointShouldBeEnabledForMysqlServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.private_endpoint_should_be_enabled_for_mysql_servers}"
    },
    "sQLServersShouldBeConfiguredWithAuditingRetentionDaysGreaterThan90DaysMonitoringEffect": {
      "value": "${var.enabled_asb_policies.sql_servers_with_auditing_to_storage_account_destination_should_be_configured_with_90_days_retention_or_higher}"
    },
    "fTPSOnlyShouldBeRequiredInYourFunctionAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.function_apps_should_require_ftps_only}"
    },
    "fTPSShouldBeRequiredInYourWebAppMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_service_apps_should_require_ftps_only}"
    },
    "azureCacheForRedisShouldUsePrivateEndpointMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_cache_for_redis_should_use_private_link}"
    },
    "appConfigurationShouldUsePrivateLinkMonitoringEffect": {
      "value": "${var.enabled_asb_policies.app_configuration_should_use_private_link}"
    },
    "bringYourOwnKeyDataProtectionShouldBeEnabledForMySqlServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.mysql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "bringYourOwnKeyDataProtectionShouldBeEnabledForPostgreSqlServersMonitoringEffect": {
      "value": "${var.enabled_asb_policies.postgresql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest}"
    },
    "subscriptionsShouldHaveAContactEmailAddressForSecurityIssuesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.subscriptions_should_have_a_contact_email_address_for_security_issues}"
    },
    "autoProvisioningOfTheLogAnalyticsAgentShouldBeEnabledOnYourSubscriptionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.auto_provisioning_of_the_log_analytics_agent_should_be_enabled_on_your_subscription}"
    },
    "emailNotificationForHighSeverityAlertsShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.email_notification_for_high_severity_alerts_should_be_enabled}"
    },
    "emailNotificationToSubscriptionOwnerForHighSeverityAlertsShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.email_notification_to_subscription_owner_for_high_severity_alerts_should_be_enabled}"
    },
    "storageAccountShouldUseAPrivateLinkConnectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.storage_accounts_should_use_private_link}"
    },
    "authenticationToLinuxMachinesShouldRequireSSHKeysMonitoringEffect": {
      "value": "${var.enabled_asb_policies.authentication_to_linux_machines_should_require_ssh_keys}"
    },
    "windowsWebServersShouldBeConfiguredToUseSecureCommunicationProtocolsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.windows_web_servers_should_be_configured_to_use_secure_communication_protocols}"
    },
    "networkWatcherShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.network_watcher_should_be_enabled}"
    },
    "AzureDefenderForResourceManagerShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_resource_manager_should_be_enabled}"
    },
    "AzureDefenderForDNSShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_dns_should_be_enabled}"
    },
    "GuestAttestationExtensionShouldBeInstalledOnSupportedLinuxVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_guest_attestation_extension_should_be_installed_on_supported_linux_virtual_machines}"
    },
    "GuestAttestationExtensionShouldBeInstalledOnSupportedLinuxVirtualMachinesScaleSetsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_guest_attestation_extension_should_be_installed_on_supported_linux_virtual_machines_scale_sets}"
    },
    "GuestAttestationExtensionShouldBeInstalledOnSupportedWindowsVirtualMachinesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_guest_attestation_extension_should_be_installed_on_supported_windows_virtual_machines}"
    },
    "GuestAttestationExtensionShouldBeInstalledOnSupportedWindowsVirtualMachinesScaleSetsMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_guest_attestation_extension_should_be_installed_on_supported_windows_virtual_machines_scale_sets}"
    },
    "installEndpointProtectionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.endpoint_protection_should_be_installed_on_your_machines}"
    },
    "endpointProtectionHealthIssuesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.endpoint_protection_health_issues_should_be_resolved_on_your_machines}"
    },
    "diagnosticsLogsInKubernetesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.resource_logs_in_azure_kubernetes_service_should_be_enabled}"
    },
    "AzureDefenderForOpenSourceRelationalDatabasesShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_defender_for_open_source_relational_databases_should_be_enabled}"
    },
    "MicrosoftDefenderCSPMShouldBeEnabledMonitoringEffect": {
      "value": "${var.enabled_asb_policies.microsoft_defender_cspm_should_be_enabled}"
    },
    "gcLinuxDiskEncryptionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_linux_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources}"
    },
    "gcWindowsDiskEncryptionMonitoringEffect": {
      "value": "${var.enabled_asb_policies.preview_windows_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources}"
    },
    "allowedContainerImagesInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_containers_should_only_use_allowed_images}"
    },
    "privilegedContainersShouldBeAvoidedEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_should_not_allow_privileged_containers}"
    },
    "allowedServicePortsInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_services_should_listen_only_on_allowed_ports}"
    },
    "memoryAndCPULimitsInKubernetesClusterEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_cluster_containers_cpu_and_memory_resource_limits_should_not_exceed_the_specified_limits}"
    },
    "kubernetesClustersShouldBeAccessibleOnlyOverHTTPSMonitoringEffect": {
      "value": "${var.enabled_asb_policies.kubernetes_clusters_should_be_accessible_only_over_https}"
    },
    "azureCosmosDBAccountsShouldHaveFirewallRulesMonitoringEffect": {
      "value": "${var.enabled_asb_policies.azure_cosmos_db_accounts_should_have_firewall_rules}"
    }
  }
  PARAMETERS
}
