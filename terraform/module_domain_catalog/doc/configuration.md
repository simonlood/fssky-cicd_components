
# Configuration

## Basic inputs
### providers
Module call needs to have provider defined. This enables multiple azurerm (subscription) scopes in one solution. F.ex if one want's to manage the whole unity scope in one solution structure and deploy all (dev, test, prod) environments in a single run. This is not a recommended pattern, but it's an option.
```
providers = {
    azurerm.solution = azurerm
  }
```

### metastore
Module expects a pre-provisioned databricks unity metastore to exist. The SP also needs to have been granted metestore admin privileges in order to greate the required objects.

```
  databricks_metastore = databricks_metastore.unity
```
Or if metastore cannot be created as terraform resource or data object:
```
  databricks_metastore = { id = "2a925285-d02f-4921-93b8-33d0fa3b0315" }
```
The metastore ID is not visible in UI (situation 2023-12-28 -Patrick), but it can be obtained with databricks CLI command "databricks metastores list" assuming that the user is account admin or metastore admin.

### resource_names
Names for the objects created for each domain need to be defined outside of the domain scope and passed in to the module with the domains configuration block s variable "resource_names".

Only exception is the catalog name that is the same as "domain_name" in configuration and nmeeds to be unique in account/tenant scope.

An example of names configured in local variable.
```
locals {
  resource_names_psu_dev = {
    storage_container                     = "uc-psu-dev" #required - azure resource
    storage_credential                    = "c1unity-dp-mi-domain-psu-dev" #required - unity
    access_connector                      = "c1unity-dp-mi-domain-psu-dev" #required - unity
    storage_external_location             = "c1unity-domain-psu-dev" #required - unity
    resource_group                        = "c1unity-dp-rg-domain-psu-dev" #optional (if domain area is configured) azure resource
    keyvault                              = "c1unity-dp-kv-psu-dev" #optional (if domain area is configured) azure resource
    storage_account                       = "c1unitydpstdomainpsudev" #optional (if domain area is configured) azure resource
    private_endpoint_keyvault             = "c1unity-dp-kv-pe-psu-dev" #optional (if domain area AND landing_zone_network is configured) azure resource
    private_endpoint_storage_account_dfs  = "c1unity-dp-st-pe-dfs-psu-dev" #optional (if domain area AND landing_zone_network is configured) azure resource
    private_endpoint_storage_account_blob = "c1unity-dp-st-pe-blob-psu-dev" #optional (if domain area AND landing_zone_network is configured) azure resource
    staging_storage_account                       = "c1unitydpststgdompsudev" #optional (if domain area is configured) azure resource
    private_endpoint_staging_storage_account_dfs  = "c1unity-dp-st-staging-pe-dfs-psu-dev" #optional (if domain area, staging storage accaount AND landing_zone_network is configured) azure resource
    private_endpoint_staging_storage_account_blob = "c1unity-dp-st-staging-pe-blob-psu-dev" #optional (if domain area, staging storage accaount AND landing_zone_network is configured) azure resource

  }
}
```

### choosing the target storage account

|target existing datalake storage|create new resource groups / areas for domains|
|---|---|
|required: </br>storage_account_for_domain_containers access_connector_resource_group|In every domain configuration block: </br > data_domain_configuration={}|


| :memo:        | Creating domain containers inside existing dataplatforms storage account, effectively locks the environment. If dataplatform solution needs to be recreated, the unity module needs to be removed before.|
|---------------|:---------------------------------------------|

### Networking
Virtual network and subnet can be configured by adding "landing_zone_network" block. Domain areas keyvault and storage account will create private links in the configured subnet.

Requires the running identity to have at least network contributor RBAC for the configured vnet.

```
  landing_zone_network = {
    virtual_network             = data.azurerm_virtual_network.vnet
    dataplatform_private_subnet = data.azurerm_subnet.dataplatform_private
  }
```

### Staging Storege Account (Optional)
Used when a storage account with storage container write access for external processes is required to provide data into the data area (external integration process writes data into Azure storage account directly). This option is available only when data domains are used. Creates a dedicated storage account with containers having individual permmission definitions.

```
  staging_storage_account = {
    storage_containers  = [
      {
        name                                = "sharepoint-files"
        storage_container_data_contributors = [data.azurerm_data_factory.dataplatform.identity[0].principal_id, data.azuread_group.domain_psu_developers.object_id]
        storage_container_data_readers = [data.azuread_group.domain_psu_readers.object_id]
      }
    ]
  }
```


### Unity catalog permissions
The module has separated privilege grant configurations for different scenarios. 

| :memo:| The identity needs to exist in Databricks Account before any privilege grants can be given. The identity is referenced by it's name.|
|--|:-------|

Full list and explanation of available privileges can be found from here:
https://learn.microsoft.com/en-us/azure/databricks/data-governance/unity-catalog/manage-privileges/


**Domains developers / data engineers**
Enables users to create and manage underlying data as well as the sql objects within the domain area in dev/test and list objects in prod (to verify deployment).
* storage_location_privilege_grant.
  * dev/test
    * ["ALL_PRIVILEGES"]
  * prod
    * ["USE_CATALOG", "USE_SCHEMA"]
* catalog_privilege_grant
  * dev/test
    * ["ALL_PRIVILEGES"]
  * prod
    * ["USE_CATALOG", "USE_SCHEMA"]

**SQL developers**
Enables users to create and manage objects.
* catalog_privilege_grant
  * dev/test
    * ["ALL_PRIVILEGES"]
  * prod
    * ["USE_CATALOG", "USE_SCHEMA"]

When granting unity privileges for service principals (or other azure apps) you need to use the principalId (AppId in AzureAD). This can be fetched from databricks account like this:
``` 
data "databricks_service_principals" "dataplatform_datafactory" {
  display_name_contains = "c1unity-dp-adf-dev"
}
....
  catalog_privilege_grant = [ {
    principal = one(data.databricks_service_principals.dataplatform_datafactory.application_ids)
    privileges = [ "ALL_PRIVILEGES" ]
  } ]
```

|configuration item   | description   |
|---|---|
|domain.storage_location_privilege_grant   | Grants configured privileges to domains/areas storage location (unity catalog). This can be used to allow data engineers access the raw blobs/files in storage. |
|domain.catalog_privilege_grant[]   |Grants configured privileges to domains catalog (unity catalog). These can be used to grant SQL developers or analysts SQL access to tables and views in the catalog, but they cannot access the underlying delta tables or other raw blobs/files.|
|domain.data_domain_configuration.storage_account_data_contributors[]   |Grants "storage blob data contributor" RBAC for the identity. Accepts list of objectIDs.</br> This can be used to grant f.ex ADF permissions to copy data to the domains data lake. Currently scoped to storage account (2023-12-29 -Patrick). **Use Enterprise app ObjectId as value**.|
|domain.data_domain_configuration.group_role_assignments.developer_aad_group   | Grants given group RBAC </br> - contributor </br> - storage blob data contributor </br> - Key Vault Secrets Officer </br> at the domain areas resource group. This can be used to grant resource level access for the developer group responsible for the domain/areas data engineering|
|domain.data_domain_configuration.staging_storage_account.storage_containers.storage_account_data_contributors[]   |Grants "storage blob data contributor" RBAC for the identity. Accepts list of objectIDs.</br> This can be used to grant f.ex ADF permissions to copy data to the domains data lake. Currently scoped to storage container (2023-04-05 -Marko Oja). **Use Enterprise app ObjectId as value**.|
|domain.data_domain_configuration.staging_storage_account.storage_containers.storage_account_data_readers[]   |Grants "storage blob data readers" RBAC for the identity. Accepts list of objectIDs.</br> This can be used to grant f.ex user/developer access permissions. Currently scoped to storage container (2023-04-05 -Marko Oja). **Use Enterprise app ObjectId as value**.|
|purview_account |Grants "storage blob data contributor" and "storage queue data contributor" RBAC for the Purview identity. Accepts an object {managed_identity} containing managed identity of the Purview Account. OPTIONAL|

### Configuration examples:

#### Existing datalake storage, f.ex dataplatform
This sample creates data domain containers in the storage account defined with variable "storage_account_for_domain_containers"  .
The Databricks access connectors will be created in the resource group configured with variable "access_connector_resource_group"
```
module "unity_domain" {
  source = "./module_domain_catalog"
  providers = {
    azurerm.solution = azurerm
  }
  storage_account_for_domain_containers = data.azurerm_storage_account.dataplatform_datalake
  access_connector_resource_group       = data.azurerm_resource_group.dataplatform
  databricks_metastore                  = databricks_metastore.unity
  domains = [
    {
      domain_name     = "ids_dev"
      owner_aad_group = "c1_dh_sg_unity_catalog_owners"
      resource_names  = local.resource_names_ids_dev
    },
    {
      domain_name     = "psu_dev"
      owner_aad_group = "c1_dh_sg_unity_catalog_owners"
      resource_names  = local.resource_names_psu_dev
    }
  ]
}
```

#### Dedicated area and resources for each configured domain
By adding "data_domain_configuration = {}" block we instruct the module to create dedicated resources for each configured domain.

If all of the domains have "data_domain_configuration" variables
* storage_account_for_domain_containers
* access_connector_resource_group

are no longer needed as the domains resources are created within their own resource group and storage account.

```
module "unity_domain" {
  source = "./module_domain_catalog"
  providers = {
    azurerm.solution = azurerm
  }
  databricks_metastore = databricks_metastore.unity
  domains = [
    {
      domain_name     = "ids_dev"
      owner_aad_group = "c1_dh_sg_unity_catalog_owners"
      resource_names  = local.resource_names_ids_dev
      data_domain_configuration = {}
    },
    {
      domain_name     = "psu_dev"
      owner_aad_group = "c1_dh_sg_unity_catalog_owners"
      resource_names  = local.resource_names_psu_dev
      data_domain_configuration = {}
    }
  ]
}
```

#### Full feature set sample: 2 domains, network, privileges (unity and rbac), dataplatform and domain area target storages
This example contains two domains with different configurations.
**Both**
* will be deployed using the same azurerm provider ("azurerm")
* will use the same metastore ("databricks_metastore")
* will add access to storages for Purview scanning ("purview_account")

**PSU**
* will have dedicated data domain/area resource group, with keyvault, storage account and databricks access connector
  * the resources will be accessible by developers belonging in AAD group "azuread_group.domain_psu_developers"
  * will join the same vnet/subnet configured in "landing_zone_network" with private endpoints
* will have staging storage account with private endpoints for external processes to store data into the data-area
* group members of "c1_dh_sg_psu_developers" can fully control all data in catalog and in data lake through databricks workspace
* Dataplatforms ADF instance has storage blob data contributor RBAC in this domains datalake storage, in order to write raw datasets there
  * additionally 3rd party SP with ObjectID "51f8a4ea-86fb-4f72-a226-c496800e3115" has been granted the same RBAC

**IDS**
* will have it's own domain/area container within dataplatforms storage account
* "dataplatform_datafactory" principal can manage the catalog objects. F.ex when ADF launches a notebook that creates tables and views in the catalog
* only members of the "c1_dh_sg_unity_catalog_owners" -group can see the domains catalog

```
module "unity_domain" {
  source = "./module_domain_catalog"
  providers = {
    azurerm.solution = azurerm
  }
  storage_account_for_domain_containers = data.azurerm_storage_account.dataplatform_datalake
  purview_account       = { id = "abcd1234-abcd-1234-abcd-123456789ab" }
  access_connector_resource_group       = data.azurerm_resource_group.dataplatform
  databricks_metastore                  = databricks_metastore.unity
  landing_zone_network = {
    virtual_network             = data.azurerm_virtual_network.vnet
    dataplatform_private_subnet = data.azurerm_subnet.dataplatform_private
  }
  domains = [
    {
      domain_name     = "psu_dev"
      owner_aad_group = "c1_dh_sg_unity_catalog_owners"
      data_domain_configuration = {
        storage_account_data_contributors = [data.azurerm_data_factory.dataplatform.identity[0].principal_id, "51f8a4ea-86fb-4f72-a226-c496800e3115"]
        names  = local.resource_names_psu_dev
        staging_storage_account = {
          storage_containers  = [
            {
              name                                = "sharepoint-files"
              storage_container_data_contributors = [data.azurerm_data_factory.dataplatform.identity[0].principal_id, data.azuread_group.domain_psu_developers.object_id]
              storage_container_data_readers = [data.azuread_group.domain_psu_readers.object_id]
            }
          ]
        }
        group_role_assignments = {
          developer_aad_group = azuread_group.domain_psu_developers
        }
      }
      catalog_privilege_grant = [
        {
          principal  = "c1_dh_sg_psu_developers"
          privileges = ["ALL_PRIVILEGES", ]
        }
      ]
      storage_location_privilege_grant = [
        {
          principal  = "c1_dh_sg_psu_developers"
          privileges = ["ALL_PRIVILEGES", ]
        }
      ]
    },
    {
      domain_name     = "ids_dev"
      owner_aad_group = "c1_dh_sg_unity_catalog_owners"

      resource_names = local.resource_names_ids_dev
      catalog_privilege_grant = [{
        principal  = one(data.databricks_service_principals.dataplatform_datafactory.application_ids)
        privileges = ["ALL_PRIVILEGES"]
      }]
    }
  ]
}
```

