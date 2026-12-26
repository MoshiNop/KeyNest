# Dependencies

The main packages of the app. The complete list with versions is in [`keynest/pubspec.yaml`](../../keynest/pubspec.yaml).

| Package | Purpose |
| :--- | :--- |
| **Vault and cryptography** | |
| `kdbx` | Reads and writes KDBX vaults |
| `argon2_ffi` | Native Argon2. Pinned to a commit with build fixes that are not on pub.dev. |
| `pointycastle`, `crypto` | Ciphers and hashes |
| `biometric_storage` | Android KeyStore and Apple Keychain |
| `zxcvbn` | Password strength |
| `otp`, `otpauth_migration` | One-time passwords and Google Authenticator export codes |
| **Cloud and network** | |
| `http`, `http_auth`, `xml` | Requests, WebDAV sign-in and responses |
| `googleapis`, `google_sign_in` | Google Drive |
| `oauth2` | OneDrive sign-in |
| **Platform** | |
| `autofill_service`, `autofill_shared` | Autofill, part of this repository |
| `file_picker_writable`, `file_selector` | Open and save files |
| `mobile_scanner` | QR code scanner |
| `window_manager`, `hotkey_manager` | Desktop window and global shortcut |
| `msix` | Windows package |

---

[Documentation](../README.md)
