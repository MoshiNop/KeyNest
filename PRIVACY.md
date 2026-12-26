# KeyNest Privacy Policy

- **Effective date:** 26 December 2026
- **Publisher:** Moshiur Rahman
- **Contact:** <moshidevs@gmail.com>

KeyNest is a free, open-source password manager. This policy describes what the app does with your data. It is written from the source code in this repository. If the app behaves differently, please report it as a bug.

## Summary

- KeyNest has no user accounts and no server of its own.
- KeyNest shows no advertising and sends no analytics or telemetry.
- Your vault is a KDBX file in a place you choose. It is encrypted and decrypted on your device.
- KeyNest does not sell, rent or share your data.

## Data stored on your device

- **Vault files.** Everything you save, including passwords, notes, one-time-password secrets and attachments, is kept in encrypted KDBX files at a location you pick: local storage, a folder granted through the Android Storage Access Framework, or your own cloud account.
- **App settings.** Preferences such as theme, timeouts and the list of recent vaults are stored in the app's private data directory. The portable Windows build stores them next to the executable.
- **Unlock credentials.** If you turn on biometric or quick unlock, the information needed to reopen a vault is kept in the secure storage of the operating system. KeyNest never receives fingerprint or face data.
- **Cloud sign-in tokens.** Access tokens of connected cloud accounts are stored on your device only.
- **Logs.** Diagnostic logs stay in the app's private storage unless you choose to send them.
- **Website icons.** If you turn on website icons, downloaded icons are cached.

## Network requests

KeyNest connects to the network only for the following purposes.

### Cloud storage you connect

Synchronisation is optional. KeyNest talks directly to the provider you connect, to list, download and upload your vault files:

| Provider | Access requested |
| :--- | :--- |
| Google Drive | `drive.file` (files created or opened with KeyNest) and `drive.appdata` (the app's own hidden folder, used to find vaults stored there by earlier versions) |
| Dropbox | `files.content.read`, `files.content.write`, `files.metadata.read` |
| Microsoft OneDrive | `Files.ReadWrite`, `offline_access` |
| WebDAV (for example Nextcloud) | The server address, user name and password you enter, sent to that server only |

Vault files are uploaded in encrypted form. You sign in with the provider itself, so KeyNest does not see your Google, Dropbox or Microsoft password. Each provider processes these requests, including your IP address, under its own privacy policy.

### GitHub (About screen)

When you open the About screen, KeyNest requests public project information (repository details, contributors and releases) from `api.github.com`. The request is unauthenticated and carries no information from your vault. GitHub receives your IP address and the user agent `KeyNest-App`. Links on that screen open in your browser.

### Website icons (off by default)

If you turn on website icons, KeyNest sends the domain of an entry's URL to Google's favicon service (`www.google.com/s2/favicons`) and, as fall-backs, to DuckDuckGo (`icons.duckduckgo.com`) and to the website itself. No other field is sent. Leave the setting off if these services should not learn which sites you keep entries for.

### Nothing else

KeyNest contacts no analytics, crash-reporting or advertising service. The analytics code inherited from the upstream project is not configured in any build, so no events are sent.

## Diagnostic logs

Logs never leave your device automatically. If you choose **Send Logs**, KeyNest builds a report with the app version, operating system, device model and the local log files. A filter removes passwords, tokens, keys and one-time-password URIs. The report can still contain technical details such as names and paths of your vaults, so review it before you send it.

On Android and iOS the report is attached to a draft e-mail to `moshidevs@gmail.com` in your own mail app. Nothing is sent until you press send. On desktop the report is shown to you, to copy or share yourself.

## Permissions

- **Camera.** Only to scan QR codes for one-time passwords. Images are processed on the device and are not stored or transmitted.
- **Biometrics.** To unlock a vault through the operating system.
- **Network.** Only for the requests listed above.
- **Storage.** To read and write the vault and key files you select.

## Clipboard

Copied passwords and other secrets are cleared from the clipboard after a timeout (30 seconds by default, configurable). On Android 13 and later they are marked as sensitive, so the system does not show them in previews. Other apps that can read the clipboard may see the content while it is there.

## Autofill

As the autofill service on Android, KeyNest receives the structure of the form being filled from the operating system, for example the app package name or website domain and the field types. It is matched against your unlocked vault on the device and is not transmitted anywhere. If you choose to save a new login, it is written to your vault.

## Children

KeyNest is a general-purpose utility and is not directed at children. It does not knowingly collect personal information from anyone, including children.

## Changes to this policy

Changes are published in this file. Its history in the project repository shows every revision.

## Contact

- Privacy questions: <moshidevs@gmail.com>
- Bug reports: <https://github.com/MoshiNop/KeyNest/issues>
- Security vulnerabilities: see [SECURITY.md](SECURITY.md)
