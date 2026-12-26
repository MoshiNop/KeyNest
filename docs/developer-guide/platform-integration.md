# Platform Integration

## Android autofill

The plugin in `deps/autofill_service` contains the Android autofill service, `FlutterMyAutofillService`.

1. Android calls `onFillRequest` with the structure of the form.
2. `AssistStructureParser` finds the fields, the app package and the web domain.
3. The service offers matching items, or asks the user to unlock KeyNest first.
4. After a login with new data, `onSaveRequest` offers to save it.

The web domain is reported by the requesting app and is not verified. See [Known limits](security-design.md#known-limits).

## Android storage

`KeyNestSafService` and `MainActivity` open vaults through the Storage Access Framework. KeyNest keeps persistent permission for the selected files and folders only, and checks the number of written bytes after each save.

## iOS autofill

The extension `KeyNestAutofill` runs in its own process with about 120 MB of memory.

```mermaid
flowchart LR
    App["KeyNest app"] -- "Encrypted vault copy, index" --> Group["App group"]
    App -- "Transformed key" --> Keychain["Shared keychain"]
    Group --> Ext["KeyNestAutofill (Swift)"]
    Keychain --> Ext
    Ext <-- "Method channel" --> Module["autofill_module (Dart)"]
```

- The app writes the vault copy and `autofill_manifest.json` to the app group `group.com.moshinop.keynest`.
- The transformed key is protected by biometrics and never leaves the device. It lets the extension open the vault without Argon2.
- `autofill_module` runs without a user interface. The Swift code draws all screens and talks to it over the channel `com.moshinop.keynest/autofill`.

## Domain matching

`credential_matcher.dart` in `autofill_shared` compares registered domains (eTLD+1) using the public suffix list. Update the list with `keynest/_tools/update_public_suffix_list.dart`.

---

[Documentation](../README.md) • Next: [Security design](security-design.md)
