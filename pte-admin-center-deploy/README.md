# Deploying PTEs via the Admin Center API

Goes with [Deploying PTEs Through the Admin Center API: Moving Off the Deprecated extensionUpload Endpoint](https://nasirmahmood.me/business-central-pte-deployment-admin-center-api/).

`Deploy-PteAdminCenter.ps1` uploads a per-tenant extension (`.app`) through the Business Central Admin Center API `pteInstall` endpoint and polls the operation until it finishes.

## Prerequisites

- PowerShell 7+ (needed for `Invoke-RestMethod -Form`).
- A Microsoft Entra app registration with the `AdminCenter.ReadWrite.All` application permission on Dynamics 365 Business Central, admin consent granted, and the app authorized in the Business Central Admin Center.
- The client secret stored in the `BC_CLIENT_SECRET` environment variable (or your pipeline secret store / Key Vault variable group).

## Usage

```powershell
$env:BC_CLIENT_SECRET = "<your-client-secret>"

./Deploy-PteAdminCenter.ps1 `
    -TenantId "<entra-tenant-id>" `
    -ClientId "<entra-app-client-id>" `
    -EnvironmentName "QA" `
    -AppFilePath ".\NM_MyExtension_1.0.0.0.app"
```

## Notes

- `-DeploymentSchedule` defaults to `Immediate`. If you pass `UpdateWindow`, the script prints the scheduled operation and exits instead of polling for hours.
- `-SyncMode` defaults to `Add`. Use `ForceSync` only when you intentionally accept destructive schema changes.
