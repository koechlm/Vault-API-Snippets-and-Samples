# Vault API Snippets & Samples

Sample code and reusable helpers for the **Autodesk Vault .NET API** (Vault Professional 2027; the 2026 release is maintained on branch [`2026.4`](../../tree/2026.4)). The repository is organized as a Visual Studio solution with focused examples you can open, build, and adapt for your own integrations.

## Getting Started

If you are new to Vault API development, start with **[Developer Guide.md](Developer%20Guide.md)**. It covers prerequisites, core concepts, authentication, common operations, and troubleshooting for both C# and PowerShell. The guide is written as an onboarding path and pairs well with the samples in this repository.

### Prerequisites

- Autodesk Vault Professional 2027 (client and/or server)
- Autodesk Vault 2027 SDK (installer is available within the Vault client's program folders). The SDK location is configured once in `Directory.Build.props` (`VaultSdkYear`); `C:\Program Files\Autodesk\Autodesk Vault 2027 SDK` must hold the latest 2027 update.
- Visual Studio 2026 or later
- .NET 10 SDK (all C# samples target `net10.0-windows`; the `Vault.ManageProperties` NuGet helper also ships a .NET Framework 4.8 build)

Open `Vault-API-Snippets-&-Samples.sln` in Visual Studio, set a sample project as the startup project, update connection settings in `App.config` or the sample code, and run.

## C# Samples

Samples live under `Vault-API-C#-Samples/` and are grouped by topic:


| Folder           | Sample                                                   | Description                                                                                                         |
| ---------------- | -------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| **Login**        | `Vault-API-Sample-LogOnUsingDialog`                      | Log in using the built-in Vault login dialog (VDF Forms).                                                           |
|                  | `Vault-API-Sample-AutodeskAccountLogin`                  | Authenticate with an Autodesk Account (Click Licensing v9).                                                         |
| **Navigation**   | `Vault-API-Sample-NavigateToVaultExplorer`               | Launch Vault Explorer and navigate via `.acr` files (see [Developer Guide — Vault Explorer navigation](Developer%20Guide.md#2-vault-explorer-navigation-acr-files) if browser links open multiple clients). |
|                  | `Vault-API-Sample-NavigateToVaultThinClient`             | Open the Vault Thin Client in the browser (`AutodeskTC/...` URLs; no `.acr` files).                                   |
| **Files**        | `API-FormsApp-UpdateProperties`                          | Windows Forms app for updating file properties via the API.                                                         |
| **Folders**      | `API-ConsoleApp-CreateFolders`                           | Create folders in the Vault hierarchy.                                                                              |
| **Items**        | `API-ConsoleApp-PromoteFileToItem`                       | Promote a file to an item.                                                                                          |
|                  | `API-ConsoleApp-UpdateItemFileAssociations`              | Update file associations on an item.                                                                                |
| **Links**        | `API-ConsoleApp-GetLinksByTargetOrParent`                | Retrieve links by target or parent entity.                                                                          |
| **ECO**          | `API-Onboarding-Create-ECO`                              | Create a change order (ECO) programmatically.                                                                       |
| **Jobs**         | `API-SampleJob-UpdatePartNumberUDP`                      | Custom Job Processor extension that updates a part-number UDP on a file.                                            |
| **VaultDialogs** | `SelectEntity`                                           | Use Vault selection dialogs to pick files, items, and other entities in a standalone app.                           |
| **Properties**   | `Vault-API-Sample-SynchronizeProperties`                 | Synchronize and update file properties (uses the ManageProperties helper).                                          |
|                  | `CustomObjects_Properties_Name-Value-Map`                | Work with custom object properties using name/value maps.                                                           |
|                  | `Vault.ManageProperties` / `Vault.ManageProperties.Core` | Reusable NuGet packages for property update and sync workflows. See each project's README for install instructions. |


Most console samples follow the same pattern: connect to Vault, perform one focused operation, and print results. Forms and dialog samples show how to integrate Vault UI components into standalone applications.

## PowerShell Script Samples

`Vault-API-PowerShell-Script-Samples/` contains complementary scripts for login, search, items, jobs, admin tasks, and ECO creation. A script template is included under `_Templates/` to help you build new samples quickly.

PowerShell scripts are deprecated, as .NET Core/PowerShell 7.2+  no longer allows to simply connect to Vault. The existing scripts are validated for **Vault 2026 with Windows PowerShell 5.1 (.NET Framework 4.8) only** and are not validated against 2027 or PowerShell 7. Each script defines the SDK location in `$VaultSdkBinPath` at the top (default: the 2026 SDK); override it to point to another SDK. Branch [`2026.4`](../../tree/2026.4) is the reference for the 2026 samples.

## Additional Resources

- **[Developer Guide.md](Developer%20Guide.md)** — recommended starting point for new developers
- **[Navigation samples](Vault-API-C%23-Samples/Navigation/README.md)** — Vault Explorer (`.acr`) vs Thin Client; registry template for `.acr` file association
- **Vault SDK samples** — the installed SDK ships its own samples (for example `HelloWorld` with navigation capabilities) under `C:\Program Files\Autodesk\Autodesk Vault <year> SDK\VS22\CSharp\`
- **Solution Items** — demo videos for navigation samples (`Vault-API-Sample-NavigateToVaultExplorer.mp4`, `Vault-API-Sample-NavigateToThinClient.mp4`)



## License

This project is licensed under the GNU General Public License v3.0. See [LICENSE.txt](LICENSE.txt) for details.