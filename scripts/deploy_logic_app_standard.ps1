param(
    [Parameter(Mandatory = $True)]
    [string]
    $env,
    [Parameter(Mandatory = $True)]
    [string]
    $resource_group,
    [Parameter(Mandatory = $True)]
    [string]
    $logic_app_name,
    [Parameter(Mandatory = $True)]
    [string]
    $logic_app_folder_name
)
Function Deploy-Workflows {
    <#
      .SYNOPSIS
        1. Build connections.<env>.json
        - get api connection definition for each (managed) api connection in connections.<env>.json 
        - set api id ja runtimeUrl for each api connectionille in connections.<env>.json
        2. Create zip file,
        - every workflow.json file under logic app folder
        - parameters.<env>.json
        - connections.<env>.json
        - host.json
        3. Deploy zip to logic app
    #>
    # 1.Build connections.<env>.json
    # - Get each (managed) api connection definition from connections.<env>.json
    # - Set api id and runtimeUrl to each connection in connections.<env>.json

    Update-ConnectionsFile "$logic_app_folder_name/deployment_files/connections.$env.json"

    # 2. Create zip file, which includes
    # - Each workflow.json file under logic app folder
    # - parameters.<env>.json, if exists
    # - connections.<env>.json
    # - host.json

    Write-Host "Generating zip package for publishing"
    $publishFolder = "logic_app_folder_name/publish"
    if (Test-Path -Path $publishFolder) {
        Remove-Item -Path "$publishFolder/*" -Recurse
    }
    else {                
        New-Item -Path $publishFolder -ItemType Directory
    }

    $filePatterns = @("workflow.json", "*.csx")
    # Loop through each file patterns
    foreach ($filePattern in $filePatterns) {
        # Get the files matching the pattern, maintaining the directory structure
        Get-ChildItem -Path $logic_app_folder_name -Recurse -Filter $filePattern | ForEach-Object {
            $destinationPath = $_.FullName.Replace($logic_app_folder_name, $publishFolder)            
            # Create the destination directory if it does not exist
            $destinationFolder = Split-Path -Path $destinationPath
            if (!(Test-Path -Path $destinationFolder)) {
                New-Item -ItemType Directory -Path $destinationFolder -Force | Out-Null
            }            
            Copy-Item -Path $_.FullName -Destination $destinationPath -Force
        }
    }

    CopyToDrop $false $publishFolder "$logic_app_folder_name/deployment_files/connections.$env.json" "connections.json"
    CopyToDrop $false $publishFolder "$logic_app_folder_name/deployment_files/parameters.$env.json" "parameters.json"
    CopyToDrop $false $publishFolder "$logic_app_folder_name/Artifacts/" "/Artifacts/"
    CopyToDrop $false $publishFolder "$logic_app_folder_name/lib/" "/lib/"
    CopyToDrop $true $publishFolder "$logic_app_folder_name/host.json" "host.json"
    Get-ChildItem -Path $publishFolder | Compress-Archive -DestinationPath "$publishFolder/publish.zip"

    Write-Host "Publishing zip package to Logic App resource"
    az functionapp deploy --resource-group $resource_group --name $logic_app_name --src-path "$publishFolder/publish.zip" --type zip
    Write-Host "Deployment finished"
}
Function Update-ConnectionsFile([string]$templateFile) {
    <#
      .SYNOPSIS
          Gets details about the api connections given in the template connections.json file and sets 
          api id and runtimeUrl values in the template
  #>
    If (-Not (Test-Path $templateFile)) {
        Write-Host "File $templateFile not found, deploying without connections"
    }
    else {
        Write-Host "Updating connections file $templateFile"
        $managedApiConnections = @{}
        $connectionsJson = Get-Content $templateFile | ConvertFrom-Json
        $connectionsJson.managedApiConnections.PSObject.Properties | ForEach-Object {
            $connectionName = $_.Name
            $connectionId = $_.Value.connection.id
            $connectionResource = az resource show --ids $connectionId 
            if ($null -eq $connectionResource) {
                throw "Could not find resource $connectionId"            
            }
            else {  
                $connectionResource = $connectionResource | ConvertFrom-Json
                $managedApiConnections["$connectionName"] = @{
                    "api"                  = @{
                        "id" = $connectionResource.Properties.api.id
                    };
                    "connection"           = @{
                        "id" = $connectionId;
                    };
                    "connectionRuntimeUrl" = $connectionResource.Properties.connectionRuntimeUrl;
                    "authentication"       = @{
                        "type" = "ManagedServiceIdentity"
                    }
                }
            }
        }
        $json = @{ "managedApiConnections" = $managedApiConnections; "serviceProviderConnections" = $connectionsJson.serviceProviderConnections; "functionConnections" = $connectionsJson.functionConnections }
        $json = ConvertTo-Json $json -Depth 5 -Compress
        $json = [Regex]::Replace($json, "\\u[a-zA-Z0-9]{ 4 }", { param($u) [Regex]::Unescape($u) })
        $json | Set-Content -Path $templateFile         
    }
}
Function CopyToDrop([bool]$mandatory, [string]$drop, [string]$sourceFileName, [string]$destinationFileName = $sourceFileName) {
    if (Test-Path -Path $sourceFileName) {
        if ($sourceFileName -Match "Artifacts") {
            Copy-Item -Path $sourceFileName -Destination "$publishFolder/$destinationFileName" -Filter "*" -Recurse
    
        }
        elseif ($sourceFileName -Match "lib") {
            Copy-Item -Path $sourceFileName -Destination "$publishFolder/$destinationFileName" -Filter "*" -Recurse
    
        }
        else {
            Copy-Item -Path $sourceFileName -Destination "$publishFolder/$destinationFileName" -Force
        }
    }
    else {
        if ($mandatory -eq $true) {
            throw "File $sourceFileName does not exist"
        }
        else {
            Write-Host "File $sourceFileName does not exist" -ForegroundColor Yellow
        }
    }  
}

Deploy-Workflows