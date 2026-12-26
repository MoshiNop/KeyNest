# KDBX and Merging

Vaults are read and written by a [copy of the `kdbx` package](../../deps/kdbx/README.md).

## Format

| | KDBX 3.1 | KDBX 4 |
| :--- | :--- | :--- |
| Ciphers | AES-256 | AES-256, ChaCha20 |
| Key derivation | AES-KDF | Argon2d, Argon2id, AES-KDF |
| Protected values | Salsa20 | ChaCha20 |

New vaults use KDBX 4.0 with Argon2d, 64 MiB memory, 3 iterations and 4 threads. Older vaults can be upgraded to KDBX 4 in the vault options. Twofish is not supported.

`KeyNestKdbxFormat` sets these parameters when it saves a vault that has the weak defaults of the package (1 MiB, 2 iterations), which includes vaults from earlier versions of KeyNest. All other vaults keep their settings.

Argon2 runs natively through [`argon2_ffi`](../../deps/argon2_ffi/README.md) in a separate isolate, and through WebAssembly on the web. Open vaults in the app with `KdbxBloc.kdbxFormat` or `KdbxFile.kdbxFormat`: a plain `KdbxFormat()` uses a slow implementation in Dart.

## Transformed keys

`TransformedKeyCredentials` hold the result of the key derivation. The iOS extension opens vaults with them, because Argon2 would exceed its memory limit. They are valid only for one revision of the vault: saving changes the salt.

## Synchronisation merge

`DropboxVaultMergeEngine` merges the local and the remote vault for all providers. It uses the version of the last sync as the base, when there is one.

| Situation | Result |
| :--- | :--- |
| Item changed on one side | The change is kept |
| Item changed on both sides, base available | Merged field by field |
| Same field changed on both sides, or no base | The newer version wins, the other goes to the history |
| Item deleted on one side, changed later on the other | The item is kept |
| Folder deleted on one side, still contains items | The items move to the root folder |

The result is validated before it is saved: unique ids, no orphaned items, no lost items.

## Manual merge

`KeyNestVaultMergeEngine` implements **Settings → Vault Merge**, which combines different vaults. `VaultMergeDuplicateStrategy` decides what happens to duplicates.

---

[Documentation](../README.md) • Next: [Cloud storage](cloud-integrations.md)
