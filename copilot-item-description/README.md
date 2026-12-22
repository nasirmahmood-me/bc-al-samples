# Copilot capability sample (Item description draft)

Goes with [Building Your First Copilot Capability in AL: Registration, Billing Type and the PromptDialog Page](https://nasirmahmood.me/build-copilot-capability-al-business-central/).

A small capability that drafts an item description from fields already on the Item record, then lets the user review or regenerate it in a `PromptDialog` before saving.

## Files

- `NMItemDescCopilotCap.EnumExt.al` — extends `Copilot Capability` with the new capability value.
- `NMItemDescCopilotReg.Codeunit.al` — registers the capability on SaaS with `Preview` availability and `Custom Billed` billing type.
- `NMItemDescCopilotInstall.Codeunit.al` / `NMItemDescCopilotUpgrade.Codeunit.al` — hooks registration into both fresh installs and upgrades.
- `NMItemDescGenerator.Codeunit.al` — reads endpoint, deployment, API key (`SecretText`), and metaprompt from `IsolatedStorage` and calls `Azure OpenAI`.
- `NMItemDescPrompt.Page.al` — `PromptDialog` page (`Extensible = false`) with `Prompt` and `Content` areas and fixed system actions.
- `NMItemCardCopilot.PageExt.al` — adds the `Sparkle` action on the Item Card to open the dialog.

## Notes

- Registration uses the four-parameter `RegisterCapability` overload with `Copilot Billing Type` (introduced in 2025 release wave 2 / BC v27). If you change the billing type later, call `ModifyCapability` in an upgrade codeunit.
- You need to seed `AOAIEndpoint`, `AOAIDeployment`, `AOAIApiKey`, and `ItemDescMetaprompt` into `IsolatedStorage` (or swap that out for App Key Vault in an AppSource app) before running the generator.
- Object IDs are in the 50200 range with the `NM` prefix. Treat these files as reference snippets and adjust permissions, length handling, and error handling for your own app.
