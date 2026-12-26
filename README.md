# Business Central AL Samples

Small AL reference snippets that go alongside my posts on [nasirmahmood.me](https://nasirmahmood.me).

These are stripped-down starting points meant to show the pattern cleanly without a full app wrapper. Adjust object IDs, permissions, and error handling before dropping anything into a client extension.

## Included so far
- [`custom-api-pages/`](./custom-api-pages/) — Custom API page setup with `ODataKeyFields`, `DelayedInsert`, and `EntityName`/`EntitySetName` ([blog post](https://nasirmahmood.me/custom-api-pages-business-central-al-gotchas/))
- [`azure-devops-project-setup/`](./azure-devops-project-setup/) — Repository layout for an AL project in Azure DevOps: separate app and test projects, a `.gitignore` for symbols and `.app` files, and a CI pipeline that compiles with ALTool ([blog post](https://nasirmahmood.me/business-central-al-azure-devops-setup/))
- [`copilot-item-description/`](./copilot-item-description/) — Copilot capability registration (billing type, install and upgrade codeunits), Azure OpenAI call with `IsolatedStorage` and `SecretText`, and a `PromptDialog` review page ([blog post](https://nasirmahmood.me/build-copilot-capability-al-business-central/))
- [`pte-admin-center-deploy/`](./pte-admin-center-deploy/) — PowerShell 7+ script to deploy a per-tenant extension (`.app`) via the Business Central Admin Center API `pteInstall` endpoint and poll the operation status ([blog post](https://nasirmahmood.me/business-central-pte-deployment-admin-center-api/))
- [`al-performance-patterns/`](./al-performance-patterns/) — Codeunit covering `SetLoadFields`, `IsEmpty`, `CalcSums`, `SetAutoCalcFields`, and `ModifyAll` ([blog post](https://nasirmahmood.me/business-central-al-performance-setloadfields-calcsums/))
