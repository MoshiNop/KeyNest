# Security Design

## Threat model

| KeyNest protects against | KeyNest cannot protect against |
| :--- | :--- |
| A cloud provider or attacker who reads the vault file | Malware or a keylogger with full access to the device |
| A lost or stolen device with a locked vault | A weak master password |
| Screenshots and previews of the app | Someone who uses the unlocked app |

## Encryption

Vaults use the KDBX format with AES-256 or ChaCha20. [KDBX and merging](kdbx-integration.md#format) lists the key derivation settings. New vaults and encrypted exports need a master password of at least 8 characters.

## Memory

- Protected values are masked in memory with random bytes until they are used.
- Locking a vault drops its decrypted contents and credentials.
- Dart cannot guarantee that every copy of a secret is erased. Key buffers are overwritten where possible.

## Locking

- Vaults lock after 5 minutes without use by default, in the foreground and in the background.
- On Windows they also lock when the session is locked or switched, or the computer sleeps.
- Changes that cannot be saved are kept in an encrypted copy and merged at the next unlock.

## Biometric unlock

Credentials are stored with `biometric_storage` in the Android KeyStore or the Apple Keychain and released only after a biometric check.

## Screen and clipboard

| Platform | Protection |
| :--- | :--- |
| Android | `FLAG_SECURE` blocks screenshots and previews, unless the user allows them |
| iOS | The app is blurred in the app switcher |
| Windows | The window is excluded from screen capture |

Copied secrets are cleared after 30 seconds by default.

## Network

KeyNest has no server, analytics or crash reporting. The [privacy policy](../../PRIVACY.md#network-requests) lists every request.

## Known limits

- Android autofill trusts the web domain that the requesting app reports. A malicious app can claim another domain. Check which app asks before you fill in a login.

---

[Documentation](../README.md) • Next: [Build and release](build-and-release.md)
