# Supported scenarios

module supports different deployment scenarios. The main architecture choices are
* Where data should be persisted. Domain area vs dataplatform
* Are there different networking requirements between domain areas (currently only one vnet can be configured for all storage private endpoints)
* Is the module used as dataplatforms extension, or as a separated management scope (f.ex providing unity domain areas in data mesh style setup)
* Is there a need to limit unity catalog scoped admin/deployment pivileges (deployment SPs require elevated access)

![Supported scenarios](./supported_deployment_scenarios.drawio.png)
