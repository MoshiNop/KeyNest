<div align="center">

<img src="docs/assets/logo/keynest-logo.svg" alt="KeyNest app icon" width="128" height="128" />

<h1>KeyNest</h1>

**An open-source password manager built on the KeePass (KDBX) format.**

Local-first, with optional sync through Google Drive, Dropbox or WebDAV.

<a href="https://github.com/MoshiNop/KeyNest/releases/latest/download/Keynest-release-arm64-v8a.apk"><img src="docs/assets/readme/download-android.png" alt="Download for Android" height="56" /></a>
&nbsp;
<a href="https://github.com/MoshiNop/KeyNest/releases/latest/download/Keynest-setup-windows-x64.exe"><img src="docs/assets/readme/download-windows.png" alt="Download for Windows" height="56" /></a>

[![Release](https://img.shields.io/github/v/release/MoshiNop/KeyNest?label=Release&color=34336A)](https://github.com/MoshiNop/KeyNest/releases/latest)
[![CI](https://github.com/MoshiNop/KeyNest/actions/workflows/ci.yml/badge.svg)](https://github.com/MoshiNop/KeyNest/actions/workflows/ci.yml)
[![KDBX 3.1 & 4](https://img.shields.io/badge/KDBX-3.1%20%7C%204-34336A)](docs/reference/compatibility.md)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-34336A)](LICENSE)

[Features](#features) •
[Security](#security) •
[Installation](#installation) •
[Development](#development) •
[Documentation](#documentation)

</div>

<br/>

<img src="docs/assets/screenshots/showcase-light.png" alt="KeyNest on desktop and Android in the light theme: the list of items, an open login with its one-time password, and the vault on a phone" width="100%" />

## Overview

KeyNest works directly on standard `.kdbx` files. There is no backend and no proprietary format: vaults are encrypted and decrypted on the device, sync through storage you already use, and stay compatible with KeePass, KeePassXC and other KDBX apps.

<img src="docs/assets/readme/overview.png" alt="Your devices, where the vault is unlocked, exchange one encrypted KDBX file with your own storage: this device, Google Drive, Dropbox or WebDAV" width="100%" />

## Features

<table>
  <tr>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/format.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Open format</b><br/>
      KDBX 3.1 and 4, read and write. Master password with optional key file.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/totp.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Two-factor codes</b><br/>
      TOTP with SHA-1, SHA-256 and SHA-512, QR code scanner and Google Authenticator import.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/cloud.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Sync</b><br/>
      Google Drive, Dropbox and WebDAV. Offline changes are combined with a three-way merge.
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/items.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Structured items</b><br/>
      Logins, payment cards, notes and records, with typed custom fields, folders and categories.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/autofill.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Autofill</b><br/>
      Android autofill service and iOS credential provider, matched by registered domain.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/health.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Vault health</b><br/>
      Reports weak and reused passwords, logins without 2FA, expired cards and duplicates.
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/generator.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Password generator</b><br/>
      5 to 40 characters with selectable character sets.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/protection.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Biometric unlock</b><br/>
      Credentials are kept in the Android KeyStore or Apple Keychain.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/transfer.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Import and export</b><br/>
      KDBX, CSV and JSON, including Bitwarden and LastPass exports and custom CSV mapping.
    </td>
  </tr>
</table>

<img src="docs/assets/screenshots/showcase-dark.png" alt="KeyNest on desktop and Android in the dark theme: the list of items, an open login, and the one-time passwords on a phone" width="100%" />

<sub>Sample data. Third-party names and logos belong to their owners.</sub>

## Security

| Area | Implementation |
| :--- | :--- |
| **Encryption** | AES-256 or ChaCha20 |
| **Key derivation** | Argon2 or AES-KDF |
| **Memory** | Passwords and other protected values stay masked until they are used |
| **Locking** | After 5 minutes of inactivity by default; on Windows also with the session |
| **Screen capture** | Blocked on Android and Windows, hidden in the iOS app switcher |
| **Clipboard** | Copied secrets are cleared after 30 seconds by default |
| **Network** | No analytics or crash reporting. All requests are listed in the [privacy policy](PRIVACY.md). |

The [security design](docs/developer-guide/security-design.md) covers the threat model and known limits. Report vulnerabilities through the [security policy](SECURITY.md).

## Installation

Get the APK (Android 7.0+) or the installer (Windows 10 and 11, x64) from the [latest release](https://github.com/MoshiNop/KeyNest/releases/latest). iOS, macOS, Linux and web can be [built from source](docs/developer-guide/build-and-release.md).

## Development

KeyNest is written in Dart with [Flutter](https://docs.flutter.dev/get-started/install).

```bash
git clone https://github.com/MoshiNop/KeyNest.git
cd KeyNest/keynest
flutter pub get
flutter run
```

Run the checks before you open a pull request:

```bash
flutter analyze
flutter test
```

Platform tools and cloud client ids are described in [Development](docs/developer-guide/development.md), the workflow in the [contributing guide](CONTRIBUTING.md).

## Documentation

| Guide | Contents |
| :--- | :--- |
| [User guide](docs/user-guide/README.md) | Vaults, autofill, sync, import and export, troubleshooting |
| [Developer guide](docs/README.md#developer-guide) | Architecture, KDBX and merging, platform integration, releases |
| [Reference](docs/README.md#reference) | Compatibility, configuration, dependencies |

## License

[GPL-3.0](LICENSE). KeyNest builds on [AuthPass](https://github.com/authpass) and its [`kdbx`](https://github.com/authpass/kdbx.dart) library.
