<div align="center">

<img src="docs/assets/banner.png" alt="KeyNest - Your keys. Your privacy. Your control." width="100%" />

<br/><br/>

**A free, open-source password manager built on the open KeePass (KDBX) format.**

[![Release](https://img.shields.io/github/v/release/MoshiNop/KeyNest?label=Release&color=34336A)](https://github.com/MoshiNop/KeyNest/releases/latest)
[![CI](https://github.com/MoshiNop/KeyNest/actions/workflows/ci.yml/badge.svg)](https://github.com/MoshiNop/KeyNest/actions/workflows/ci.yml)
[![KDBX 3.1 & 4](https://img.shields.io/badge/KDBX-3.1%20%7C%204-338833)](docs/reference/compatibility.md)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-34336A)](LICENSE)

[Download](https://github.com/MoshiNop/KeyNest/releases/latest) •
[User Guide](docs/user-guide/README.md) •
[Developer Guide](docs/README.md#developer-guide) •
[Security](SECURITY.md) •
[Privacy](PRIVACY.md)

</div>

Your passwords live in one encrypted file that you own. Keep it on your device or in your own cloud, and open it with any KeePass-compatible app. No account, no subscription, no tracking.

<br/>

<img src="docs/assets/screenshots/showcase-light.png" alt="KeyNest on desktop and Android in the light theme: the list of items, an open login with its one-time password, and the vault on a phone" width="100%" />

<br/><br/>

<img src="docs/assets/screenshots/showcase-dark.png" alt="KeyNest on desktop and Android in the dark theme: the list of items, an open login, and the one-time passwords on a phone" width="100%" />

<sub>The vault in the pictures is made up. Names and logos of other services belong to their owners.</sub>

## Features

| Feature | What you get |
| :--- | :--- |
| **Open format** | Reads and writes KDBX 3.1 and 4 vaults, with master password and optional key file |
| **Everything in one place** | Logins, payment cards, notes, records and custom fields |
| **Two-factor codes** | Built-in TOTP authenticator with QR code scanner |
| **Autofill** | Android autofill service and iOS credential provider |
| **Your own cloud** | Sync through Google Drive, Dropbox or WebDAV, with automatic merging of changes |
| **Vault health** | Finds weak and reused passwords, missing two-factor codes and expired cards |
| **Import and export** | KDBX, CSV and JSON, including files from Bitwarden and LastPass |
| **Protection** | Biometric unlock, auto-lock, clipboard clearing and blocked screenshots |

## Installation

Download the APK for Android or the installer for Windows from the [latest release](https://github.com/MoshiNop/KeyNest/releases/latest). The [installation guide](docs/user-guide/installation.md) has the details.

To build from source, install [Flutter](https://docs.flutter.dev/get-started/install) and run:

```bash
git clone https://github.com/MoshiNop/KeyNest.git
cd KeyNest/keynest
flutter pub get
flutter run
```

See [Development](docs/developer-guide/development.md) for the tools each platform needs.

## Contributing

Contributions are welcome. Read the [contributing guide](CONTRIBUTING.md) first. Report vulnerabilities privately, as described in the [security policy](SECURITY.md).

## License

KeyNest is released under the [GNU General Public License v3.0](LICENSE). It builds on the work of the [AuthPass](https://github.com/authpass) project and the KeePass community.
