# Architecture

## Repository

| Path | Contents |
| :--- | :--- |
| `keynest/` | The Flutter app |
| `autofill_shared/` | Domain matching and vault index shared by the app and the iOS extension (pure Dart) |
| `autofill_module/` | Headless Flutter module inside the iOS extension |
| `deps/autofill_service/` | Android autofill plugin |
| `deps/kdbx/`, `deps/argon2_ffi/` | Changed copies of packages: KDBX format and native Argon2 |
| `docs/` | Documentation |

Inside `keynest/lib/`:

| Path | Contents |
| :--- | :--- |
| `bloc/` | State: open vaults, app settings, file sources |
| `cloud_storage/` | Cloud providers and synchronisation |
| `services/` | Import and export, vault merge, Android storage, security |
| `autofill/` | Vault copy for the iOS extension |
| `ui/` | Screens, widgets and design system |
| `l10n/` | Translations |
| `env/` | Entry points for each build type |
| `utils/` | TOTP, password generator, key files and helpers |

## Layers

```mermaid
flowchart TD
    UI["Screens and widgets"] --> Bloc["KdbxBloc, AppDataBloc, CloudStorageBloc"]
    UI --> Services["Services"]
    Bloc --> Kdbx["kdbx package"]
    Services --> Kdbx
    Bloc --> Source["FileSource"]
    Source --> Local["Local file, Android SAF"]
    Source --> Cloud["CloudStorageProvider"]
    Bloc --> Sync["KeyNestCloudSyncManager"]
    Sync --> Cloud
```

| Class | Responsibility |
| :--- | :--- |
| `KdbxBloc` | Opens, saves, locks and closes vaults |
| `AppDataBloc` | Settings and recent files |
| `CloudStorageBloc` | Available providers and their sign-in |
| `KeyNestCloudSyncManager` | Synchronises vaults after saves and on request |
| `SecurityService` | Auto-lock and clipboard clearing |

State reaches the UI through `provider` and Dart streams.

## Saving

1. The UI changes a `KdbxEntry` and calls `KdbxBloc.saveFile`.
2. The vault is encrypted and written through its `FileSource`. Local files are replaced atomically and keep a backup.
3. A synchronisation follows shortly after, if the vault has one.

If a vault cannot be saved when it locks, `vault_recovery_store.dart` keeps an encrypted copy and merges it at the next unlock.

## Data model

KeyNest adds no format of its own. Everything is stored in standard KDBX fields:

| Data | Stored as |
| :--- | :--- |
| Item type (`login`, `card`, `note`, `record`, `twoFactor`) | String field `ItemType` |
| Category | String field `ItemCategory` |
| Kind of a custom field | Custom data `FieldType_<field name>` |
| Passwords, PINs, TOTP secrets | `ProtectedValue` |
| Earlier versions | KDBX history |
| Deletions | KDBX deleted objects |

`KeyNestItemTypeHelper` reads and writes these fields. Use it instead of the field names, and use `isSensitiveFieldKey` to decide whether a value must be protected.

---

[Documentation](../README.md) • Next: [KDBX and merging](kdbx-integration.md)
