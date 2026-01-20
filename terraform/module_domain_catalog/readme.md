# module_domain_catalog

This module creates and links domain areas
* storage account with container
* key vault
* databricks access connector

resources to given Unity metastore.

## Supported scenarios

[Supported Scenarios](./doc/module_supported_scenarios.md) are described in depth under /docs.
Basically there are two main deployment scenarios
1. Data (domain) area is deployed together with dataplatform. Data is persisted within dataplatforms datalake storage account.
1. Data (domain) area is deployed in it's own management scope. Each area (domain) has it's own resource group with Key vault, Access connector and data lake storage account.

## Requirements

* Databricks Workspace that is connected to target metastore (API calls go through the workspace)
* Principal needs to be 
    * added to the workspace
    * Databricks account admin. This is required for creating storage credential objects (https://docs.databricks.com/api/azure/workspace/storagecredentials)
    * metastore admin (group recommended). (Missing role causes errors with "missing USE CATALOG privilege" and "CREATE/ MANAGED STORAGE on External Location") [https://docs.databricks.com/api/azure/workspace/externallocations/create]
* Principal needs following RBACs depending on the use case
    * existing dataplatform (container for each domain/area)
        * resource group scope
            * Owner (or contributor + user access administrator)
    * data domain areas (dedicated resource group for each domain/area)
        * subscription scope
            * Owner (or contributor + user access administrator)
        * virtual network scope
            * network contributor
    


## Configuration
Module usage and configuration are described under [configuration](./doc/configuration.md) page

## Databricks Unity catalog domain scope and resources
The module creates the needed Azure resources and links them to Databricks objects.
It also provides placeholders to easily grant permissions (Databricks) to the domains catalog and/or underlying storage location.
![Domain area structure and resources](./doc/domain_resources.drawio.png)