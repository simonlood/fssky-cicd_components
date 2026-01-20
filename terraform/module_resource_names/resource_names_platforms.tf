### Naming rules for each resource can be checked from here: https://docs.microsoft.com/en-us/azure/azure-resource-manager/management/resource-name-rules
### Abbreviations use MS recommendation when possible https://docs.microsoft.com/en-us/azure/cloud-adoption-framework/ready/azure-best-practices/resource-abbreviations

locals {
  platform_name_stubs = {
    # Resource groups
    resource_group                     = "rg"
    resource_group_general             = "rg-general"
    resource_group_vm                  = "rg-vm"
    resource_group_dbr_managed_etl     = "rg-dbr-managed-etl"
    resource_group_nw                  = "rg-nw"
    resource_group_apim                = "rg-apim"
    resource_group_network             = "rg-network"
    resource_group_application_gateway = "rg-agw"

    # Generic data resources
    databricks_workspace_etl = "dbw-etl"
    data_factory             = "adf"
    key_vault                = "kv"
    log_analytics_workspace  = "log"
    log_analytics_workbook   = "wrkbk"
    purview_instance         = "pview"

    # Functions & web app resources
    application_insights      = "appi"
    function_app_python       = "func-python"
    function_app_dotnet       = "func-dotnet"
    function_app_pwsh         = "func-pwsh"
    api_management            = "apim"
    app_service_plan_windows  = "plan-windows"
    app_service_plan_linux    = "plan-linux"
    app_service_plan_workflow = "plan-workflow"
    static_web_app            = "stapp"

    # Machine learning, AI
    machine_learning_workspace = "mlw"
    cognitive_services         = "cog"
    image_build_compute        = "ibc"

    # Queues & integration
    logic_app                    = "logic"
    eventgrid_domain             = "evgd"
    eventgrid_topic              = "evgt"
    eventgrid_event_subscription = "evgs"
    eventhub                     = "evh"
    eventhub_namespace           = "evhns"
    service_bus_namespace        = "sb"
    service_bus_queue            = "sbq"
    service_bus_topic            = "sbt"
    service_bus_subscription     = "sbs"

    # Virtual Machines, containers
    container_registry                          = "cr"
    windows_virtual_machine_integration_runtime = "vm-ir"
    virtual_machine_scale_set                   = "vmss"
    shared_image_gallery                        = "sig" ## This resource was not included in MS abbreviation list 2021.10.14. "sig" is the simplest guess.
    compute_gallery                             = "gal" ## Renamed shared image gallery, found under Gallery	Microsoft.Compute/galleries
    managed_integration_runtime                 = "vm-mg-ir"
    virtual_machine_name                        = "vm"

    # Databases
    cosmosdb   = "cosmos"
    sql_server = "sql"
    sqldb      = "sqldb"
    sqlmi      = "sqlmi"

    ## sql servers 1-63 chars
    mssql_server_internal = "sql-internal"
    mssql_server_external = "sql-external"

    ## sql databases 1-128 chars
    mssql_database_metabase = "sqldb-metabase"
    mssql_database_dw       = "sqldw"

    synapse_analytics                    = "syn"
    synapse_analytics_dedicated_sql_pool = "syndp"
    synapse_analytics_spark_pool         = "synsp"

    # storage account name length 3 - 24 chars
    storage_account_staging          = "st-staging"
    storage_account_log              = "st-logs"
    storage_account_datalake         = "st-datalake"
    storage_account_internal         = "st-internal"
    storage_account_external         = "st-external"
    storage_account_virtual_machines = "st-vm"
    storage_account_backend          = "st-backend"

    # Networking
    virtual_network     = "vnet"
    virtual_network_hub = "vnet-hub"

    ## Generic subnet if no requirements for different zones. 
    subnet           = "snet"
    subnet_private   = "snet-private"
    subnet_container = "snet-container"
    subnet_devops    = "snet-devopsagent"
    subnet_gateway   = "snet-gateway"
    subnet_adf_ir    = "snet-ir"
    subnet_hub       = "snet-hub"
    subnet_bastion   = "snet-hub-bastion"
    subnet_firewall  = "snet-hub-firewall"

    ## network security groups
    network_security_group_private     = "nsg-private"
    network_watcher                    = "nw"
    network_security_group_hub         = "nsg-hub"
    network_security_group_hub_bastion = "nsg-hub-bastion"

    # Databricks networking
    subnet_databricks_host                      = "snet-dbrhost"
    subnet_databricks_container                 = "snet-dbrcontainer"
    network_security_group_databricks_host      = "nsg-dbrhost"
    network_security_group_databricks_container = "nsg-dbrcontainer"

    # network_interface_vm_ir = "nic-vm-ir"
    virtual_network_gateway = "vgw"
    virtual_network_peering = "peer"

    # private endpoints
    private_endpoint_st                            = "pe-st"
    private_endpoint_sql_server_internal           = "pe-sql-internal"
    private_endpoint_sql                           = "pe-sql"
    private_endpoint_sqlmi                         = "pe-sqlmi"
    private_endpoint_storage_account_datalake_dfs  = "pe-st-datalake-dfs"
    private_endpoint_storage_account_datalake_blob = "pe-st-datalake-blob"
    private_endpoint_storage_account_internal_blob = "pe-st-internal-blob"
    private_endpoint_storage_account_internal_file = "pe-st-internal-file"
    private_endpoint_storage_account_internal_dfs  = "pe-st-internal-dfs"
    private_endpoint_storage_account_staging_blob  = "pe-st-staging-blob"
    private_endpoint_storage_account_staging_dfs   = "pe-st-staging-dfs"
    private_endpoint_storage_account_logs_blob     = "pe-st-logs-blob"
    private_endpoint_storage_account_logs_queue    = "pe-st-logs-queue"
    private_endpoint_storage_account_logs_file     = "pe-st-logs-file"
    private_endpoint_storage_account_logs_table    = "pe-st-logs-table"
    private_endpoint_key_vault                     = "pe-kv"
    private_endpoint_data_factory                  = "pe-adf"
    private_endpoint_data_factory_portal           = "pe-adf-portal"
    private_endpoint_container_registry            = "pe-cr"
    private_endpoint_machine_learning_workspace    = "pe-mlw"
    private_endpoint_cognitive_services            = "pe-cog"

    private_dns_zone_group     = "pdnszg"
    private_service_connection = "psc"

    # managed private endpoints
    ## managed private endpoints are created in MS managed vnets, such as Data factorys managed vnet
    private_endpoint_managed_sql_server_internal           = "pe-mg-sql-internal"
    private_endpoint_managed_sqlmi_internal                = "pe-mg-sqlmi-internal"
    private_endpoint_managed_storage_account_datalake_dfs  = "pe-mg-st-datalake-dfs"
    private_endpoint_managed_storage_account_internal_blob = "pe-mg-st-internal-blob"
    private_endpoint_managed_storage_account_staging_blob  = "pe-mg-st-staging-blob"
    private_endpoint_managed_storage_account_log_blob      = "pe-mg-st-log-blob"
    private_endpoint_managed_key_vault                     = "pe-mg-kv"

    # nat gateway
    nat_gateway = "ng"

    # application gateway
    application_gateway                  = "agw"
    application_gateway_waf_policy       = "agw-wafpol"
    application_gateway_frontend_ip      = "agw-feip"
    application_gateway_frontend_port    = "agw-feport"
    application_gateway_backend_pool     = "agw-be"
    application_gateway_backend_setting  = "agw-http"
    application_gateway_listener         = "agw-listener"
    application_gateway_routing_rule     = "agw-rule"
    application_gateway_probe            = "agw-probe"
    application_gateway_ssl_cert         = "agw-ssl"
    application_gateway_redirect_config  = "agw-redirect"
    application_gateway_url_path_map     = "agw-urlmap"
    application_gateway_rewrite_rule_set = "agw-rewrite"
    application_gateway_redirect         = "agw-rdc"

    # network peering
    network_peering_hub   = "peering-hub"
    network_peering_spoke = "peering-spoke"

    # fabric resources
    fabric_capacity = "fc"

    # User managed identities
    user_assigned_identity                     = "id"
    user_assigned_identity_application_gateway = "id-agw"

    # Public ips
    public_ip                     = "pip"
    public_ip_nat_gateway         = "pip-ng"
    public_ip_vm_ir               = "pip-vmir"
    public_ip_application_gateway = "pip-agw"

    # Cost Management
    cost_anomaly_alert = "caa"
  }
}
