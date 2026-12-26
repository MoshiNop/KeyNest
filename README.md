<div align="center">

<img src="docs/assets/banner.png" alt="KeyNest - Your keys. Your privacy. Your control." width="100%" />

<br/>

**The free, open-source password manager that keeps your vault in your hands.**

Logins, cards, notes and two-factor codes in one encrypted file that you own.<br/>
No account. No subscription. No tracking.

<a href="https://github.com/MoshiNop/KeyNest/releases/latest/download/Keynest-release-arm64-v8a.apk"><img src="docs/assets/readme/download-android.png" alt="Download for Android" height="56" /></a>
&nbsp;
<a href="https://github.com/MoshiNop/KeyNest/releases/latest/download/Keynest-setup-windows-x64.exe"><img src="docs/assets/readme/download-windows.png" alt="Download for Windows" height="56" /></a>

[![Release](https://img.shields.io/github/v/release/MoshiNop/KeyNest?label=Release&color=34336A)](https://github.com/MoshiNop/KeyNest/releases/latest)
[![CI](https://github.com/MoshiNop/KeyNest/actions/workflows/ci.yml/badge.svg)](https://github.com/MoshiNop/KeyNest/actions/workflows/ci.yml)
[![KDBX 3.1 & 4](https://img.shields.io/badge/KDBX-3.1%20%7C%204-34336A)](docs/reference/compatibility.md)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-34336A)](LICENSE)

[Features](#features) •
[Security](#security) •
[Get started](#get-started) •
[Documentation](#documentation) •
[Contributing](#contributing)

</div>

<br/>

<img src="docs/assets/screenshots/showcase-light.png" alt="KeyNest on desktop and Android in the light theme: the list of items, an open login with its one-time password, and the vault on a phone" width="100%" />

## Why KeyNest

Most password managers keep your vault on their servers. KeyNest has no servers. Your vault is a standard KeePass (KDBX) file that is encrypted on your device and stored where you choose, so you can move it, back it up or open it with another KeePass-compatible app at any time.

<img src="docs/assets/readme/overview.png" alt="Your devices, where the vault is unlocked, exchange one encrypted KDBX file with your own storage: this device, Google Drive, Dropbox or WebDAV" width="100%" />

## Features

<table>
  <tr>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/format.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Open format</b><br/>
      Reads and writes KDBX 3.1 and 4 vaults, with a master password and an optional key file.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/totp.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Two-factor codes</b><br/>
      Built-in authenticator with a QR code scanner, next to the login or on its own.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/cloud.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Your own cloud</b><br/>
      Sync through Google Drive, Dropbox or WebDAV. Works offline and merges changes from all devices.
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/items.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Everything in one place</b><br/>
      Logins, payment cards, notes and records, with custom fields, folders and categories.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/autofill.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Autofill</b><br/>
      Fills logins in apps and browsers on Android and iOS, matched by the registered domain.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/health.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Vault health</b><br/>
      Finds weak and reused passwords, missing two-factor codes, expired cards and duplicates.
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/generator.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Password generator</b><br/>
      Creates strong passwords with the length and characters you choose.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/protection.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Biometric unlock</b><br/>
      Opens your vault with a fingerprint or face, and locks it again when you are away.
    </td>
    <td width="33%" valign="top">
      <img src="docs/assets/readme/transfer.svg" alt="" width="44" height="44" /><br/><br/>
      <b>Easy to switch</b><br/>
      Imports and exports KDBX, CSV and JSON, and reads files from Bitwarden and LastPass.
    </td>
  </tr>
</table>

<img src="docs/assets/screenshots/showcase-dark.png" alt="KeyNest on desktop and Android in the dark theme: the list of items, an open login, and the one-time passwords on a phone" width="100%" />

<sub>The vault in the pictures is made up. Names and logos of other services belong to their owners.</sub>

## Security

| Area | What KeyNest does |
| :--- | :--- |
| **Encryption** | AES-256 or ChaCha20, with Argon2 key derivation for new vaults. Everything happens on your device. |
| **Locking** | Vaults lock after 5 minutes without use by default. |
| **Screen and clipboard** | Android blocks screenshots, Windows excludes the app from screen capture, and copied secrets are cleared after 30 seconds by default. |
| **Privacy** | No KeyNest server, no analytics and no crash reporting. The [privacy policy](PRIVACY.md) lists every network request. |
| **Transparency** | The code is public, and the [security design](docs/developer-guide/security-design.md) also names the limits. |

> [!IMPORTANT]
> Nobody can reset your master password, not even the developers. Keep a backup of your vault and a safe copy of the password.

Found a vulnerability? Please report it privately, as described in the [security policy](SECURITY.md).

## Get started

1. **Install** KeyNest from the [latest release](https://github.com/MoshiNop/KeyNest/releases/latest). The [installation guide](docs/user-guide/installation.md) explains which file you need.
2. **Create a vault**, or open an existing `.kdbx` file from KeePass, KeePassXC or a similar app.
3. **Import** your passwords from your old password manager or browser.
4. **Connect your cloud** if you want to use the vault on several devices.

<details>
<summary><b>Build from source</b></summary>
<br/>

Install [Flutter](https://docs.flutter.dev/get-started/install), then run:

```bash
git clone https://github.com/MoshiNop/KeyNest.git
cd KeyNest/keynest
flutter pub get
flutter run
```

[Development](docs/developer-guide/development.md) lists the tools each platform needs.

</details>

## Documentation

| Guide | For |
| :--- | :--- |
| [User guide](docs/user-guide/README.md) | Vaults, autofill, cloud sync, import and troubleshooting |
| [Developer guide](docs/README.md#developer-guide) | Architecture, file format, platform integration and releases |
| [Reference](docs/README.md#reference) | Compatibility, configuration and dependencies |

## Contributing

Bug reports, ideas, translations and code are welcome. Start with the [contributing guide](CONTRIBUTING.md), or [open an issue](https://github.com/MoshiNop/KeyNest/issues).

## License

KeyNest is released under the [GNU General Public License v3.0](LICENSE). It builds on the work of the [AuthPass](https://github.com/authpass) project and the KeePass community.

<div align="center">
<br/>
<img src="docs/assets/logo/keynest-logo.svg" alt="KeyNest" width="48" height="48" />
<br/>
<sub><b>KeyNest</b><br/>Your keys. Your privacy. Your control.</sub>
</div>
