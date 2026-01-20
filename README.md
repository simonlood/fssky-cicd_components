# IacModules/cicd_components

Reusable Azure DevOps CI/CD pipeline templates and helper scripts for deploying various Azure workloads.

## Overview

This repository contains standardized pipeline templates, PowerShell scripts, and ARM templates to streamline deployments across Azure services including:

- Azure Functions (.NET and Python)
- Logic Apps Standard
- Azure Data Factory
- Databricks
- Terraform infrastructure

## Pipeline Templates

### Azure Functions

- **build_and_deploy_function_app_dotnet.yml** - Build and deploy .NET Core Function Apps to Windows
- **build_and_deploy_function_app_python.yml** - Build and deploy Python Function Apps to Linux

### Data & Analytics

- **deploy_data_factory_to_target_env.yml** - Deploy Azure Data Factory to target environments
- **deploy_databricks_notebooks.yml** - Deploy notebooks to Databricks workspace

### Integration

- **deploy_logic_app_standard.yml** - Deploy Logic App Standard workflows

### Infrastructure

- **terraform_with_manual_approval.yml** - Terraform deployment with manual approval gates
- **terraform_with_manual_approval_oidc.yml** - Terraform deployment using OIDC authentication

### Utilities

- **copy_data_asset_configuration.yml** - Copy data assets between environments
- **network_tester.yml** - Network connectivity testing
