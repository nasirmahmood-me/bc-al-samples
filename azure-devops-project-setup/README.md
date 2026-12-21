# Azure DevOps project setup for AL

Goes with [Business Central AL and Azure DevOps: Setting Up a Project the Right Way](https://nasirmahmood.me/business-central-al-azure-devops-setup/).

This is the repository layout from that post, filled in with a small extension so there's something to build:

```
.
├── app/                  AL project: app.json and src/
├── test/                 Test app with a dependency on app/
├── pipelines/
│   └── ci.yml            PR and main builds: install ALTool, check symbols, compile with CodeCop and PTECop
└── .gitignore
```

A few notes:

- The test app lives in its own project, so test code never ships with the extension.
- `.alpackages/`, `.altestrunner/` and `*.app` are ignored. The pipeline should get symbols fresh on every build.
- `build.code-workspace` isn't committed. The pipeline creates it with `al workspace create`.
- The symbols step in `ci.yml` only checks that `.alpackages` exists. The stable ALTool on NuGet (18.x) has no command to download symbols, so plug in whatever your team uses to restore them.
- The compile step only builds. Running the tests needs a container or an online sandbox, which I'll cover in the CI/CD part of the series.

Object IDs are in the 50100 range and objects use the NM prefix, same as the other samples here.
