# Microsoft policies policy module

This module create Azure policy assignment for CIS 1.4 and Azure security benchmark policy set and enable listed policies.

## List of policies that need manual checks, but are enabled with CIS policies

Adopt biometric authentication mechanisms
Audit user account status
Review account provisioning logs
Review user accounts
Review user privileges
Reassign or remove user privileges as needed
Identify and authenticate network devices
Satisfy token quality requirements
Automate account management
Manage system and admin accounts
Monitor access across the organization
Notify when account is not needed
Implement training for protecting authenticators
Audit privileged functions
Monitor privileged role assignment
Restrict access to privileged accounts
Revoke privileged roles as appropriate
Use privileged identity management
Authorize access to security functions and information
Authorize and manage access
Enforce mandatory and discretionary access control policies
Enforce logical access
Require approval for account creation
Review user groups and applications with access to sensitive data
Design an access control model
Employ least privilege access
Establish and document change control processes
Authorize remote access
Document mobility training
Document remote access guidelines
Implement controls to secure alternate work sites
Provide privacy training
Authenticate to cryptographic module
Block untrusted and unsigned processes that run from USB
Manage gateways
Perform a trend analysis on threats
Perform vulnerability scans
Review malware detections report weekly
Review threat protection status weekly
Update antivirus definitions
Detect network services that have not been authorized or approved
Document security operations
Turn on sensors for endpoint security solution
Configure actions for noncompliant devices
Develop and maintain baseline configurations
Enforce security configuration settings
Establish a configuration control board
Establish and document a configuration management plan
Implement an automated configuration management tool
Protect data in transit using encryption
Protect passwords with encryption
Configure workstations to check for digital certificates
Define a physical key management process
Define cryptographic use
Define organizational requirements for cryptographic key management
Determine assertion requirements
Issue public key certificates
Manage symmetric cryptographic keys
Restrict access to private keys
Determine auditable events
Configure Azure Audit capabilities
Review audit data
Disable authenticators upon termination
Terminate user session automatically
Control information flow
Employ flow control mechanisms of encrypted information
Establish firewall and router configuration standards
Establish network segmentation for card holder data environment
Identify and manage downstream information exchanges
Establish a data leakage management procedure
Protect special information
Implement controls to secure all media
Govern and monitor audit processing activities
Adhere to retention periods defined
Retain security policies and procedures
Retain terminated user data
Remediate information system flaws
Correlate Vulnerability scan information
Enable dual or joint authorization
Protect audit information
Maintain integrity of audit system
Alert personnel of information spillage
Develop an incident response plan
Set automated notifications for new and trending cloud applications in your organization
Verify security functions
Network Watcher should be enabled
Control physical access
Manage the input, output, processing, and storage of data
Review label activity and analytics
Audit VMs that do not use managed disks
Verify software, firmware and information integrity
Maintain availability of information
Enforce user uniqueness
Support personal verification credentials issued by legal authorities
Ensure cryptographic mechanisms are under configuration management


# Module call

```
module "microsoft_policies" {
  source              = "../../cicd_components/terraform/module_policy_microsoft_policies"
  management_group_id = data.azurerm_management_group.policy_sandbox.id
  managed_identity_id = [data.azurerm_user_assigned_identity.policy_umi.id] # OPTIONAL
  resource_names      = module.resource_names.policy
  location            = local.location # OPTIONAL (Default "west europe")

  enabled_cis_policies = {
    resource_logs_in_azure_data_lake_store_should_be_enabled                                                                                   = "AuditIfNotExists"
    virtual_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources                                     = "AuditIfNotExists"
    sql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest                                                                       = "Audit" / "Deny"
    key_vaults_should_have_purge_protection_enabled                                                                                            = "Audit" / "Deny"
    function_apps_should_use_managed_identity                                                                                                  = "AuditIfNotExists"
    azure_defender_for_key_vault_should_be_enabled                                                                                             = "AuditIfNotExists"
    key_vault_keys_should_have_an_expiration_date                                                                                              = "Audit" / "Deny"
    transparent_data_encryption_on_sql_databases_should_be_enabled                                                                             = "AuditIfNotExists"
    vulnerability_assessment_should_be_enabled_on_sql_managed_instance                                                                         = "AuditIfNotExists"
    microsoft_defender_for_containers_should_be_enabled                                                                                        = "AuditIfNotExists"
    an_azure_active_directory_administrator_should_be_provisioned_for_sql_servers                                                              = "AuditIfNotExists"
    azure_defender_for_app_service_should_be_enabled                                                                                           = "AuditIfNotExists"
    storage_accounts_should_restrict_network_access_using_virtual_network_rules                                                                = "Audit" / "Deny"
    app_service_apps_should_use_managed_identity                                                                                               = "AuditIfNotExists"
    azure_defender_for_storage_should_be_enabled                                                                                               = "AuditIfNotExists"
    storage_accounts_should_restrict_network_access                                                                                            = "Audit" / "Deny"
    resource_logs_in_logic_apps_should_be_enabled                                                                                              = "AuditIfNotExists"
    resource_logs_in_iot_hub_should_be_enabled                                                                                                 = "AuditIfNotExists"
    function_apps_should_require_ftps_only                                                                                                     = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_security_operations                                                                        = "AuditIfNotExists"
    secure_transfer_to_storage_accounts_should_be_enabled                                                                                      = "Audit" / "Deny"
    resource_logs_in_batch_accounts_should_be_enabled                                                                                          = "AuditIfNotExists"
    auto_provisioning_of_the_log_analytics_agent_should_be_enabled_on_your_subscription                                                        = "AuditIfNotExists"
    app_service_apps_should_require_ftps_only                                                                                                  = "AuditIfNotExists"
    azure_defender_for_servers_should_be_enabled                                                                                               = "AuditIfNotExists"
    subscriptions_should_have_a_contact_email_address_for_security_issues                                                                      = "AuditIfNotExists"
    preview_storage_account_public_access_should_be_disallowed                                                                                 = "Audit" / "Deny"
    connection_throttling_should_be_enabled_for_postgresql_database_servers                                                                    = "AuditIfNotExists"
    app_service_apps_should_have_client_certificates_incoming_client_certificates_enabled                                                      = "Audit"
    external_accounts_with_read_permissions_should_be_removed_from_your_subscription                                                           = "AuditIfNotExists"
    azure_defender_for_sql_servers_on_machines_should_be_enabled                                                                               = "AuditIfNotExists"
    email_notification_for_high_severity_alerts_should_be_enabled                                                                              = "AuditIfNotExists"
    storage_accounts_should_use_customer_managed_key_for_encryption                                                                            = "Audit"
    app_service_apps_that_use_python_should_use_the_latest_python_version                                                                      = "AuditIfNotExists"
    function_apps_that_use_python_should_use_the_latest_python_version                                                                         = "AuditIfNotExists"
    app_service_apps_that_use_php_should_use_the_latest_php_version                                                                            = "AuditIfNotExists"
    azure_defender_for_azure_sql_database_servers_should_be_enabled                                                                            = "AuditIfNotExists"
    resource_logs_in_event_hub_should_be_enabled                                                                                               = "AuditIfNotExists"
    system_updates_should_be_installed_on_your_machines                                                                                        = "AuditIfNotExists"
    sql_servers_with_auditing_to_storage_account_destination_should_be_configured_with_90_days_retention_or_higher                             = "AuditIfNotExists"
    app_service_apps_should_use_latest_http_version                                                                                            = "AuditIfNotExists"
    app_service_apps_should_have_resource_logs_enabled                                                                                         = "AuditIfNotExists"
    mfa_should_be_enabled_for_accounts_with_write_permissions_on_your_subscription                                                             = "AuditIfNotExists"
    app_service_apps_should_have_authentication_enabled                                                                                        = "AuditIfNotExists"
    key_vault_secrets_should_have_an_expiration_date                                                                                           = "Audit" / "Deny"
    function_apps_that_use_java_should_use_the_latest_java_version                                                                             = "AuditIfNotExists"
    app_service_apps_should_only_be_accessible_over_https                                                                                      = "Audit"
    auditing_on_sql_server_should_be_enabled                                                                                                   = "AuditIfNotExists"
    azure_defender_for_sql_should_be_enabled_for_unprotected_azure_sql_servers                                                                 = "AuditIfNotExists"
    azure_defender_for_sql_should_be_enabled_for_unprotected_sql_managed_instances                                                             = "AuditIfNotExists"
    sql_managed_instances_should_use_customer_managed_keys_to_encrypt_data_at_rest                                                             = "Audit" / "Deny"
    role_based_access_control_rbac_should_be_used_on_kubernetes_services                                                                       = "Audit"
    monitor_missing_endpoint_protection_in_azure_security_center                                                                               = "AuditIfNotExists"
    resource_logs_in_search_services_should_be_enabled                                                                                         = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations                                                                  = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations                                                                  = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations                                                                  = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations                                                                  = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations                                                                  = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations                                                                  = "AuditIfNotExists"
    only_approved_vm_extensions_should_be_installed                                                                                            = "Audit" / "Deny"
    an_activity_log_alert_should_exist_for_specific_policy_operations                                                                          = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_policy_operations                                                                          = "AuditIfNotExists"
    function_apps_should_have_authentication_enabled                                                                                           = "AuditIfNotExists"
    resource_logs_in_data_lake_analytics_should_be_enabled                                                                                     = "AuditIfNotExists"
    storage_accounts_should_allow_access_from_trusted_microsoft_services                                                                       = "Audit" / "Deny"
    resource_logs_in_key_vault_should_be_enabled                                                                                               = "AuditIfNotExists"
    enforce_ssl_connection_should_be_enabled_for_postgresql_database_servers                                                                   = "Audit"
    function_apps_should_use_latest_http_version                                                                                               = "AuditIfNotExists"
    mfa_should_be_enabled_on_accounts_with_read_permissions_on_your_subscription                                                               = "AuditIfNotExists"
    function_apps_should_have_client_certificates_incoming_client_certificates_enabled                                                         = "Audit"
    log_checkpoints_should_be_enabled_for_postgresql_database_servers                                                                          = "AuditIfNotExists"
    log_connections_should_be_enabled_for_postgresql_database_servers                                                                          = "AuditIfNotExists"
    disconnections_should_be_logged_for_postgresql_database_servers                                                                            = "AuditIfNotExists"
    vulnerability_assessment_should_be_enabled_on_your_sql_servers                                                                             = "AuditIfNotExists"
    app_service_apps_should_use_the_latest_tls_version                                                                                         = "AuditIfNotExists"
    external_accounts_with_owner_permissions_should_be_removed_from_your_subscription                                                          = "AuditIfNotExists"
    resource_logs_in_service_bus_should_be_enabled                                                                                             = "AuditIfNotExists"
    resource_logs_in_azure_stream_analytics_should_be_enabled                                                                                  = "AuditIfNotExists"
    function_apps_should_use_the_latest_tls_version                                                                                            = "AuditIfNotExists"
    storage_account_containing_the_container_with_activity_logs_must_be_encrypted_with_byok                                                    = "AuditIfNotExists"
    azure_key_vaults_should_use_private_link                                                                                                   = "Audit"
    azure_defender_for_open_source_relational_databases_should_be_enabled                                                                      = "AuditIfNotExists"
    azure_key_vault_should_use_rbac_permission_model                                                                                           = "Audit" / "Deny"
    public_network_access_on_azure_sql_database_should_be_disabled                                                                             = "Audit" / "Deny"
    key_vaults_should_have_soft_delete_enabled	                                                                                               = "Audit" / "Deny"
    management_ports_should_be_closed_on_your_virtual_machines                                                                                 = "AuditIfNotExists"
    infrastructure_encryption_should_be_enabled_for_azure_database_for_postgreaql_servers                                                      = "Audit" / "Deny"
    all_flow_log_resources_should_be_in_enabled_state                                                                                          = "Audit"
    atorage_accounts_should_have_infrastructure_encryption                                                                                     = "Audit" / "Deny"
    audit_flow_logs_configuration_for_every_virtual_network                                                                                    = "Audit"
    cosmos_db_database_accounts_should_have_local_authentication_methods_disabled                                                              = "Audit" / "Deny"
    cosmosdb_accounts_should_use_private_link                                                                                                  = "Audit"
    public_network_access_should_be_disabled_for_postgresql_flexible_servers                                                                   = "Audit" / "Deny"
    storage_accounts_should_use_private_link                                                                                                   = "AuditIfNotExists"
    azure_cosmos_db_accounts_should_have_firewall_rules                                                                                        = "Audit" / "Deny"
    app_service_app_slots_that_use_python_should_use_a_specified_python_version                                                                = "AuditIfNotExists"
    audit_usage_of_custom_rbac_roles                                                                                                           = "Audit"
    microsoft_defender_for_azure_cosmos_db_should_be_enabled                                                                                   = "AuditIfNotExists"
    public_network_access_should_be_disabled_for_postgresql_servers                                                                            = "Audit" / "Deny"
    an_activity_log_alert_should_exist_for_specific_administrative_operations_groups_delete                                                    = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations_rules_delete                                                     = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations_rules_write                                                      = "AuditIfNotExists"
    an_activity_log_alert_should_exist_for_specific_administrative_operations_groups_write                                                     = "AuditIfNotExists"
    machines_should_be_configured_to_periodically_check_for_missing_system_updates                                                             = "Audit" / "Deny"
    azure_defender_for_dns_should_be_enabled                                                                                                   = "AuditIfNotExists"
    flow_logs_should_be_configured_for_every_network_security_group                                                                            = "Audit"
    azure_defender_for_resource_manager_should_be_enabled                                                                                      = "AuditIfNotExists"
    managed_disks_should_be_double_encrypted_with_both_platform_managed_and_customer_managed_keys                                              = "Audit" / "Deny"
    keys_should_have_a_rotation_policy_ensuring_that_their_rotation_is_scheduled_within_the_specified_number_of_days_after_creation            = "Audit"
    function_app_slots_that_use_java_should_use_a_specified_java_version                                                                       = "AuditIfNotExists"
    app_service_app_slots_that_use_php_should_use_a_specified_php_version                                                                      = "AuditIfNotExists"
    storage_accounts_should_have_the_specified_minimum_tls_version                                                                             = "Audit" / "Deny"
    sql_databases_should_have_vulnerability_findings_resolved                                                                                  = "AuditIfNotExists"
    function_app_slots_that_use_java_should_use_a_specified_java_version_the_number                                                            = "Integer"
    app_service_app_slots_that_use_php_should_use_a_specified_php_version_the_number                                                           = "Integer"
    app_service_app_slots_that_use_python_should_use_a_specified_python_version_the_number                                                     = "Integer"
    keys_should_have_a_rotation_policy_ensuring_that_their_rotation_is_scheduled_within_the_specified_number_of_days_after_creation_the_number = "Integer"
  }
  enabled_asb_policies = {
    preview_certificates_should_have_the_specified_maximum_validity_period                                          = "audit" / "deny" 
    key_vault_secrets_should_have_an_expiration_date                                                                = "Audit" / "Deny"
    key_vault_keys_should_have_an_expiration_date                                                                   = "Audit" / "Deny"
    storage_accounts_should_restrict_network_access                                                                 = "Audit" / "Deny"
    audit_usage_of_custom_rbac_roles                                                                                = "Audit"
    secure_transfer_to_storage_accounts_should_be_enabled                                                           = "Audit" / "Deny"
    service_fabric_clusters_should_have_the_clusterprotectionlevel_property_set_to_encryptandsign                   = "Audit" / "Deny"
    service_fabric_clusters_should_only_use_azure_active_directory_for_client_authentication                        = "Audit" / "Deny"
    only_secure_connections_to_your_azure_cache_for_redis_should_be_enabled                                         = "Audit" / "Deny"
    storage_accounts_should_be_migrated_to_new_azure_resource_manager_resources                                     = "Audit" / "Deny"
    virtual_machines_should_be_migrated_to_new_azure_resource_manager_resources                                     = "Audit" / "Deny"
    automation_account_variables_should_be_encrypted                                                                = "Audit" / "Deny"
    preview_machines_should_be_configured_to_periodically_check_for_missing_system_updates                          = "Audit" / "Deny"
    function_apps_should_only_be_accessible_over_https                                                              = "Audit"
    app_service_apps_should_only_be_accessible_over_https                                                           = "Audit" / "Deny"
    microsoft_defender_for_sql_status_should_be_protected_for_arc_enabled_sql_servers                               = "Audit"
    authorized_ip_ranges_should_be_defined_on_kubernetes_services                                                   = "Audit"
    sql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest                                            = "Audit" / "Deny"
    sql_managed_instances_should_use_customer_managed_keys_to_encrypt_data_at_rest                                  = "Audit" / "Deny"
    azure_policy_add_on_for_kubernetes_service_aks_should_be_installed_and_enabled_on_your_clusters                 = "Audit"
    preview_kubernetes_clusters_should_gate_deployment_of_vulnerable_images                                         = "Audit" / "Deny"
    kubernetes_cluster_pods_and_containers_should_only_run_with_approved_user_and_group_ids                         = "Audit" / "Deny"
    azure_kubernetes_service_clusters_should_have_defender_profile_enabled                                          = "Audit"
    kubernetes_clusters_should_not_allow_container_privilege_escalation                                             = "Audit"
    kubernetes_cluster_containers_should_not_share_host_process_id_or_host_ipc_namespace                            = "Audit" / "Deny"
    kubernetes_cluster_containers_should_run_with_a_read_only_root_file_system                                      = "Audit" / "Deny"
    kubernetes_cluster_containers_should_only_use_allowed_capabilities                                              = "Audit" / "Deny"
    kubernetes_cluster_containers_should_only_use_allowed_apparmor_profiles                                         = "Audit" / "Deny"
    kubernetes_cluster_pods_should_only_use_approved_host_network_and_port_range                                    = "Audit" / "Deny"
    kubernetes_cluster_pod_hostpath_volumes_should_only_use_allowed_host_paths                                      = "Audit" / "Deny"
    preview_storage_account_public_access_should_be_disallowed                                                      = "audit" / "deny"
    geo_redundant_backup_should_be_enabled_for_azure_database_for_mariadb                                           = "Audit"
    geo_redundant_backup_should_be_enabled_for_azure_database_for_postgresql                                        = "Audit"
    app_service_apps_should_have_client_certificates_incoming_client_certificates_enabled                           = "Audit"
    geo_redundant_backup_should_be_enabled_for_azure_database_for_mysql                                             = "Audit"
    enforce_ssl_connection_should_be_enabled_for_postgresql_database_servers                                        = "Audit"
    enforce_ssl_connection_should_be_enabled_for_mysql_database_servers                                             = "Audit"
    function_apps_should_have_client_certificates_incoming_client_certificates_enabled                              = "Audit"
    cognitive_services_accounts_should_enable_data_encryption_with_a_customer_managed_key                           = "Audit" / "Deny"
    azure_cosmos_db_accounts_should_use_customer_managed_keys_to_encrypt_data_at_rest                               = "audit" / "deny"
    cosmos_db_database_accounts_should_have_local_authentication_methods_disabled                                   = "Audit" / "Deny"
    key_vaults_should_have_purge_protection_enabled                                                                 = "Audit" / "Deny"
    key_vaults_should_have_soft_delete_enabled                                                                      = "Audit" / "Deny"
    storage_accounts_should_use_customer_managed_key_for_encryption                                                 = "Audit"
    storage_accounts_should_restrict_network_access_using_virtual_network_rules                                     = "Audit" / "Deny"
    container_registries_should_be_encrypted_with_a_customer_managed_key                                            = "Audit" / "Deny"
    container_registries_should_not_allow_unrestricted_network_access                                               = "Audit"
    container_registries_should_use_private_link                                                                    = "Audit"
    azure_event_grid_domains_should_use_private_link                                                                = "Audit"
    azure_event_grid_topics_should_use_private_link                                                                 = "Audit"
    azure_signalr_service_should_use_private_link                                                                   = "Audit"
    azure_machine_learning_workspaces_should_be_encrypted_with_a_customer_managed_key                               = "Audit" / "Deny"
    azure_machine_learning_workspaces_should_use_private_link                                                       = "Audit"
    azure_web_application_firewall_should_be_enabled_for_azure_front_door_entry_points                              = "Audit" / "Deny"
    web_application_firewall_waf_should_be_enabled_for_application_gateway                                          = "Audit" / "Deny"
    public_network_access_should_be_disabled_for_mariadb_servers                                                    = "Audit"
    public_network_access_should_be_disabled_for_mysql_servers                                                      = "Audit"
    public_network_access_should_be_disabled_for_postgresql_servers                                                 = "Audit"
    vm_image_builder_templates_should_use_private_link                                                              = "Audit" / "Deny"
    azure_key_vault_should_have_firewall_enabled                                                                    = "Audit"
    preview_private_endpoint_should_be_configured_for_key_vault                                                     = "Audit"
    azure_spring_cloud_should_use_network_injection                                                                 = "Audit" / "Deny"
    private_endpoint_connections_on_azure_sql_database_should_be_enabled                                            = "Audit"
    public_network_access_on_azure_sql_database_should_be_disabled                                                  = "Audit" / "Deny"
    cognitive_services_accounts_should_restrict_network_access                                                      = "Audit" / "Deny"
    cognitive_services_accounts_should_disable_public_network_access                                                = "Audit" / "Deny"
    api_management_services_should_use_a_virtual_network                                                            = "Audit"
    kubernetes_clusters_should_not_use_the_default_namespace                                                        = "Audit" / "Deny"
    kubernetes_clusters_should_disable_automounting_api_credentials                                                 = "Audit" / "Deny"
    kubernetes_clusters_should_not_grant_cap_sys_admin_security_capabilities                                        = "Audit" / "Deny"
    preview_vtpm_should_be_enabled_on_supported_virtual_machines                                                    = "Audit"
    preview_secure_boot_should_be_enabled_on_supported_windows_virtual_machines                                     = "Audit"
    log_analytics_agent_should_be_installed_on_your_virtual_machine_for_azure_security_center_monitoring            = "AuditIfNotExists"
    log_analytics_agent_should_be_installed_on_your_virtual_machine_scale_sets_for_azure_security_center_monitoring = "AuditIfNotExists"
    vulnerabilities_in_security_configuration_on_your_virtual_machine_scale_sets_should_be_remediated               = "AuditIfNotExists"
    endpoint_protection_solution_should_be_installed_on_virtual_machine_scale_sets                                  = "AuditIfNotExists"
    system_updates_on_virtual_machine_scale_sets_should_be_installed                                                = "AuditIfNotExists"
    guest_configuration_extension_should_be_installed_on_your_machines                                              = "AuditIfNotExists"
    virtual_machines_guest_configuration_extension_should_be_deployed_with_system_assigned_managed_identity         = "AuditIfNotExists"
    windows_defender_exploit_guard_should_be_enabled_on_your_machines                                               = "AuditIfNotExists"
    windows_machines_should_meet_requirements_of_the_azure_compute_security_baseline                                = "AuditIfNotExists"
    linux_machines_should_meet_requirements_for_the_azure_compute_security_baseline                                 = "AuditIfNotExists"
    resource_logs_in_iot_hub_should_be_enabled                                                                      = "AuditIfNotExists"
    resource_logs_in_virtual_machine_scale_sets_should_be_enabled                                                   = "AuditIfNotExists"
    resource_logs_in_azure_stream_analytics_should_be_enabled                                                       = "AuditIfNotExists"
    an_azure_active_directory_administrator_should_be_provisioned_for_sql_servers                                   = "AuditIfNotExists"
    resource_logs_in_service_bus_should_be_enabled                                                                  = "AuditIfNotExists"
    resource_logs_in_search_services_should_be_enabled                                                              = "AuditIfNotExists"
    resource_logs_in_logic_apps_should_be_enabled                                                                   = "AuditIfNotExists"
    resource_logs_in_key_vault_should_be_enabled                                                                    = "AuditIfNotExists"
    resource_logs_in_event_hub_should_be_enabled                                                                    = "AuditIfNotExists"
    resource_logs_in_azure_data_lake_store_should_be_enabled                                                        = "AuditIfNotExists"
    resource_logs_in_data_lake_analytics_should_be_enabled                                                          = "AuditIfNotExists"
    resource_logs_in_batch_accounts_should_be_enabled                                                               = "AuditIfNotExists"
    transparent_data_encryption_on_sql_databases_should_be_enabled                                                  = "AuditIfNotExists"
    auditing_on_sql_server_should_be_enabled                                                                        = "AuditIfNotExists"
    preview_system_updates_should_be_installed_on_your_machines_powered_by_update_center                            = "AuditIfNotExists"
    management_ports_of_virtual_machines_should_be_protected_with_just_in_time_network_access_control               = "AuditIfNotExists"
    adaptive_application_controls_for_defining_safe_applications_should_be_enabled_on_your_machines                 = "AuditIfNotExists"
    allowlist_rules_in_your_adaptive_application_control_policy_should_be_updated                                   = "AuditIfNotExists"
    subnets_should_be_associated_with_a_network_security_group                                                      = "AuditIfNotExists"
    internet_facing_virtual_machines_should_be_protected_with_network_security_groups                               = "AuditIfNotExists"
    non_internet_facing_virtual_machines_should_be_protected_with_network_security_groups                           = "AuditIfNotExists"
    vulnerabilities_in_security_configuration_on_your_machines_should_be_remediated                                 = "AuditIfNotExists"
    virtual_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources          = "AuditIfNotExists"
    a_vulnerability_assessment_solution_should_be_enabled_on_your_virtual_machines                                  = "AuditIfNotExists"
    all_network_ports_should_be_restricted_on_network_security_groups_associated_to_your_virtual_machine            = "AuditIfNotExists"
    sql_databases_should_have_vulnerability_findings_resolved                                                       = "AuditIfNotExists"
    sql_servers_on_machines_should_have_vulnerability_findings_resolved                                             = "AuditIfNotExists"
    a_maximum_of_3_owners_should_be_designated_for_your_subscription                                                = "AuditIfNotExists"
    there_should_be_more_than_one_owner_assigned_to_your_subscription                                               = "AuditIfNotExists"
    mfa_should_be_enabled_on_accounts_with_owner_permissions_on_your_subscription                                   = "AuditIfNotExists"
    accounts_with_owner_permissions_on_azure_resources_should_be_mfa_enabled                                        = "AuditIfNotExists"
    accounts_with_write_permissions_on_azure_resources_should_be_mfa_enabled                                        = "AuditIfNotExists"
    accounts_with_read_permissions_on_azure_resources_should_be_mfa_enabled                                         = "AuditIfNotExists"
    deprecated_accounts_with_owner_permissions_should_be_removed_from_your_subscription                             = "AuditIfNotExists"
    blocked_accounts_with_owner_permissions_on_azure_resources_should_be_removed                                    = "AuditIfNotExists"
    deprecated_accounts_should_be_removed_from_your_subscription                                                    = "AuditIfNotExists"
    blocked_accounts_with_read_and_write_permissions_on_azure_resources_should_be_removed                           = "AuditIfNotExists"
    guest_accounts_with_owner_permissions_on_azure_resources_should_be_removed                                      = "AuditIfNotExists"
    external_accounts_with_write_permissions_should_be_removed_from_your_subscription                               = "AuditIfNotExists"
    guest_accounts_with_write_permissions_on_azure_resources_should_be_removed                                      = "AuditIfNotExists"
    guest_accounts_with_read_permissions_on_azure_resources_should_be_removed                                       = "AuditIfNotExists"
    function_apps_should_have_remote_debugging_turned_off                                                           = "AuditIfNotExists"
    app_service_apps_should_have_remote_debugging_turned_off                                                        = "AuditIfNotExists"
    function_apps_should_not_have_cors_configured_to_allow_every_resource_to_access_your_apps                       = "AuditIfNotExists"
    app_service_apps_should_not_have_cors_configured_to_allow_every_resource_to_access_your_apps                    = "AuditIfNotExists"
    azure_ddos_protection_standard_should_be_enabled                                                                = "AuditIfNotExists"
    azure_defender_for_sql_should_be_enabled_for_unprotected_azure_sql_servers                                      = "AuditIfNotExists"
    azure_defender_for_sql_should_be_enabled_for_unprotected_sql_managed_instances                                  = "AuditIfNotExists"
    vulnerability_assessment_should_be_enabled_on_your_sql_servers                                                  = "AuditIfNotExists"
    vulnerability_assessment_should_be_enabled_on_sql_managed_instance                                              = "AuditIfNotExists"
    adaptive_network_hardening_recommendations_should_be_applied_on_internet_facing_virtual_machines                = "AuditIfNotExists"
    management_ports_should_be_closed_on_your_virtual_machines                                                      = "AuditIfNotExists"
    ip_forwarding_on_your_virtual_machine_should_be_disabled                                                        = "AuditIfNotExists"
    vulnerabilities_in_container_security_configurations_should_be_remediated                                       = "AuditIfNotExists"
    preview_network_traffic_data_collection_agent_should_be_installed_on_windows_virtual_machines                   = "AuditIfNotExists"
    preview_network_traffic_data_collection_agent_should_be_installed_on_linux_virtual_machines                     = "AuditIfNotExists"
    preview_all_internet_traffic_should_be_routed_via_your_deployed_azure_firewall                                  = "AuditIfNotExists"
    preview_log_analytics_extension_should_be_installed_on_your_windows_azure_arc_machines                          = "AuditIfNotExists"
    preview_log_analytics_extension_should_be_installed_on_your_linux_azure_arc_machines                            = "AuditIfNotExists"
    windows_machines_should_have_log_analytics_agent_installed_on_azure_arc                                         = "AuditIfNotExists"
    linux_machines_should_have_log_analytics_agent_installed_on_azure_arc                                           = "AuditIfNotExists"
    azure_defender_for_key_vault_should_be_enabled                                                                  = "AuditIfNotExists"
    azure_defender_for_azure_sql_database_servers_should_be_enabled                                                 = "AuditIfNotExists"
    azure_defender_for_sql_servers_on_machines_should_be_enabled                                                    = "AuditIfNotExists"
    azure_defender_for_storage_should_be_enabled                                                                    = "AuditIfNotExists"
    azure_defender_for_app_service_should_be_enabled                                                                = "AuditIfNotExists"
    microsoft_defender_for_containers_should_be_enabled                                                             = "AuditIfNotExists"
    azure_defender_for_servers_should_be_enabled                                                                    = "AuditIfNotExists"
    preview_azure_arc_enabled_kubernetes_clusters_should_have_the_azure_policy_extension_installed                  = "AuditIfNotExists"
    preview_azure_arc_enabled_kubernetes_clusters_should_have_microsoft_defender_for_cloud_extension_installed      = "AuditIfNotExists"
    container_registry_images_should_have_vulnerability_findings_resolved                                           = "AuditIfNotExists"
    running_container_images_should_have_vulnerability_findings_resolved                                            = "AuditIfNotExists"
    azure_backup_should_be_enabled_for_virtual_machines                                                             = "AuditIfNotExists"
    function_apps_should_use_managed_identity                                                                       = "AuditIfNotExists"
    app_service_apps_should_use_managed_identity                                                                    = "AuditIfNotExists"
    app_service_apps_should_have_resource_logs_enabled                                                              = "AuditIfNotExists"
    app_service_apps_should_use_the_latest_tls_version                                                              = "AuditIfNotExists"
    function_apps_should_use_the_latest_tls_version                                                                 = "AuditIfNotExists"
    app_service_apps_that_use_php_should_use_the_latest_php_version                                                 = "AuditIfNotExists"
    app_service_apps_that_use_java_should_use_the_latest_java_version                                               = "AuditIfNotExists"
    function_apps_that_use_java_should_use_the_latest_java_version                                                  = "AuditIfNotExists"
    app_service_apps_that_use_python_should_use_the_latest_python_version                                           = "AuditIfNotExists"
    private_endpoint_should_be_enabled_for_postgresql_servers                                                       = "AuditIfNotExists"
    private_endpoint_should_be_enabled_for_mariadb_servers                                                          = "AuditIfNotExists"
    private_endpoint_should_be_enabled_for_mysql_servers                                                            = "AuditIfNotExists"
    sql_servers_with_auditing_to_storage_account_destination_should_be_configured_with_90_days_retention_or_higher  = "AuditIfNotExists"
    function_apps_should_require_ftps_only                                                                          = "AuditIfNotExists"
    app_service_apps_should_require_ftps_only                                                                       = "AuditIfNotExists"
    azure_cache_for_redis_should_use_private_link                                                                   = "AuditIfNotExists"
    app_configuration_should_use_private_link                                                                       = "AuditIfNotExists"
    mysql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest                                          = "AuditIfNotExists"
    postgresql_servers_should_use_customer_managed_keys_to_encrypt_data_at_rest                                     = "AuditIfNotExists"
    subscriptions_should_have_a_contact_email_address_for_security_issues                                           = "AuditIfNotExists"
    auto_provisioning_of_the_log_analytics_agent_should_be_enabled_on_your_subscription                             = "AuditIfNotExists"
    email_notification_for_high_severity_alerts_should_be_enabled                                                   = "AuditIfNotExists"
    email_notification_to_subscription_owner_for_high_severity_alerts_should_be_enabled                             = "AuditIfNotExists"
    storage_accounts_should_use_private_link                                                                        = "AuditIfNotExists"
    authentication_to_linux_machines_should_require_ssh_keys                                                        = "AuditIfNotExists"
    windows_web_servers_should_be_configured_to_use_secure_communication_protocols                                  = "AuditIfNotExists"
    network_watcher_should_be_enabled                                                                               = "AuditIfNotExists"
    azure_defender_for_resource_manager_should_be_enabled                                                           = "AuditIfNotExists"
    azure_defender_for_dns_should_be_enabled                                                                        = "AuditIfNotExists"
    preview_guest_attestation_extension_should_be_installed_on_supported_linux_virtual_machines                     = "AuditIfNotExists"
    preview_guest_attestation_extension_should_be_installed_on_supported_linux_virtual_machines_scale_sets          = "AuditIfNotExists"
    preview_guest_attestation_extension_should_be_installed_on_supported_windows_virtual_machines                   = "AuditIfNotExists"
    preview_guest_attestation_extension_should_be_installed_on_supported_windows_virtual_machines_scale_sets        = "AuditIfNotExists"
    endpoint_protection_should_be_installed_on_your_machines                                                        = "AuditIfNotExists"
    endpoint_protection_health_issues_should_be_resolved_on_your_machines                                           = "AuditIfNotExists"
    resource_logs_in_azure_kubernetes_service_should_be_enabled                                                     = "AuditIfNotExists"
    azure_defender_for_open_source_relational_databases_should_be_enabled                                           = "AuditIfNotExists"
    microsoft_defender_cspm_should_be_enabled                                                                       = "AuditIfNotExists"
    preview_linux_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources    = "AuditIfNotExists"
    preview_windows_machines_should_encrypt_temp_disks_caches_and_data_flows_between_compute_and_storage_resources  = "AuditIfNotExists"
    kubernetes_cluster_containers_should_only_use_allowed_images                                                    = "Deny"
    kubernetes_cluster_should_not_allow_privileged_containers                                                       = "Deny"
    kubernetes_cluster_services_should_listen_only_on_allowed_ports                                                 = "Deny"
    kubernetes_cluster_containers_cpu_and_memory_resource_limits_should_not_exceed_the_specified_limits             = "Deny"
    kubernetes_clusters_should_be_accessible_only_over_https                                                        = "Deny"
    azure_cosmos_db_accounts_should_have_firewall_rules                                                             = "Deny"
  }
}
```
