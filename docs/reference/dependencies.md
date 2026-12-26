# Dependencies

The main packages of the app. The complete list with versions is in [`keynest/pubspec.yaml`](../../keynest/pubspec.yaml).

| Package | Purpose |
| :--- | :--- |
| **Vault and cryptography** | |
| `kdbx` | Reads and writes KDBX vaults. [Copy](../../deps/kdbx/README.md) with Argon2id support. |
| `argon2_ffi` | Native Argon2. [Copy](../../deps/argon2_ffi/README.md) with Argon2id support and error handling. |
| `pointycastle`, `crypto` | Ciphers and hashes |
| `biometric_storage` | Android KeyStore and Apple Keychain |
| `zxcvbn` | Password strength |
| `otp`, `otpauth_migration` | One-time passwords and Google Authenticator export codes |
| **Cloud and network** | |
| `http`, `http_auth`, `xml` | Requests, WebDAV sign-in and responses |
| `googleapis`, `google_sign_in` | Google Drive |
| **Platform** | |
| `autofill_service`, `autofill_shared` | Autofill, part of this repository |
| `file_picker_writable`, `file_selector` | Open and save files |
| `mobile_scanner` | QR code scanner |
| `window_manager`, `hotkey_manager` | Desktop window and global shortcut |
| `msix` | Windows package |

---

[Documentation](../README.md)
