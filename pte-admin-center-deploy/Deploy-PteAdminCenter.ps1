<#
.SYNOPSIS
    Deploys a Business Central per-tenant extension (.app) via the Admin Center API.
.DESCRIPTION
    Requests a client-credentials token, uploads the .app file to the Admin Center
    API pteInstall endpoint (v2.29), and polls the operation until completion.
    Requires PowerShell 7+ for Invoke-RestMethod -Form and reads the client secret
    from the BC_CLIENT_SECRET environment variable.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$TenantId,

    [Parameter(Mandatory)]
    [string]$ClientId,

    [Parameter(Mandatory)]
    [string]$EnvironmentName,

    [Parameter(Mandatory)]
    [string]$AppFilePath,

    [ValidateSet("Immediate", "UpdateWindow")]
    [string]$DeploymentSchedule = "Immediate",

    [ValidateSet("Add", "ForceSync", "Development")]
    [string]$SyncMode = "Add",

    [bool]$AcceptIsvEula = $true,

    [int]$PollIntervalSeconds = 20
)

$ErrorActionPreference = "Stop"

$clientSecret = $env:BC_CLIENT_SECRET
if ([string]::IsNullOrWhiteSpace($clientSecret)) {
    throw "BC_CLIENT_SECRET environment variable is not set."
}

if (-not (Test-Path -LiteralPath $AppFilePath)) {
    throw "App file not found: $AppFilePath"
}

# Client credentials token for Business Central
$token = (Invoke-RestMethod -Method Post `
    -Uri "https://login.microsoftonline.com/$TenantId/oauth2/v2.0/token" `
    -Body @{
        grant_type    = "client_credentials"
        client_id     = $ClientId
        client_secret = $clientSecret
        scope         = "https://api.businesscentral.dynamics.com/.default"
    }).access_token

$headers = @{ Authorization = "Bearer $token" }
$baseUri = "https://api.businesscentral.dynamics.com/admin/v2.29/applications/BusinessCentral/environments/$EnvironmentName"

# Upload the .app and schedule the install (PowerShell 7+ for -Form)
$op = Invoke-RestMethod -Method Post -Uri "$baseUri/apps/pteInstall" -Headers $headers -Form @{
    extensionFile      = Get-Item -LiteralPath $AppFilePath
    deploymentSchedule = $DeploymentSchedule
    syncMode           = $SyncMode
    acceptIsvEula      = $AcceptIsvEula.ToString().ToLowerInvariant()
}

$op | Select-Object id, appId, targetAppVersion, status, scheduleKind

if ($DeploymentSchedule -eq "UpdateWindow") {
    Write-Host "Install scheduled for the environment update window (operation $($op.id))."
    return
}

do {
    Start-Sleep -Seconds $PollIntervalSeconds
    $state = Invoke-RestMethod -Method Get -Headers $headers `
        -Uri "$baseUri/apps/$($op.appId)/operations/$($op.id)"
    Write-Host "Status: $($state.status)"
} while ($state.status -in @("scheduled", "running"))

if ($state.status -ne "succeeded") {
    throw "PTE install ended with status '$($state.status)': $($state.errorMessage)"
}

Write-Host "PTE install succeeded for app $($op.appId) version $($op.targetAppVersion)."
