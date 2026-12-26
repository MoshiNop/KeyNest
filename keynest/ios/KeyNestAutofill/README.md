# KeyNest iOS Autofill Extension

Offers logins from KeyNest in Safari and other apps.

| File | Purpose |
| :--- | :--- |
| `CredentialProviderViewController.swift` | Entry point called by iOS |
| `CredentialListViewController.swift` | List of matching logins |
| `ConfigurationViewController.swift` | Screen shown when the extension is turned on |
| `AutofillVaultStore.swift` | Reads vault copies and keys shared by the app |
| `AutofillEngine.swift` | Runs [`autofill_module`](../../../autofill_module/README.md) |

See [Platform integration](../../../docs/developer-guide/platform-integration.md#ios-autofill).
