# autofill_shared

Pure Dart code shared by the app and the iOS autofill extension.

| File | Purpose |
| :--- | :--- |
| `autofill_manifest.dart` | Index of the vault copies for the extension |
| `credential_matcher.dart` | Finds items for a website or app by registered domain (eTLD+1) |

The package must not depend on Flutter, to keep the extension small.

See [Platform integration](../docs/developer-guide/platform-integration.md#domain-matching).
