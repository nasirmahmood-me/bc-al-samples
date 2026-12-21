# Business Central AL Samples

Small AL reference snippets that go alongside my posts on [nasirmahmood.me](https://nasirmahmood.me).

These are stripped-down starting points meant to show the pattern cleanly without a full app wrapper. Adjust object IDs, permissions, and error handling before dropping anything into a client extension.

## Included so far
- [`custom-api-pages/`](./custom-api-pages/) — Custom API page setup with `ODataKeyFields`, `DelayedInsert`, and `EntityName`/`EntitySetName` ([blog post](https://nasirmahmood.me/custom-api-pages-business-central-al-gotchas/))
- [`azure-devops-project-setup/`](./azure-devops-project-setup/) — Repository layout for an AL project in Azure DevOps: separate app and test projects, a `.gitignore` for symbols and `.app` files, and a CI pipeline that compiles with ALTool ([blog post](https://nasirmahmood.me/business-central-al-azure-devops-setup/))
