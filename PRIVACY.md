# KeyNest Privacy Policy

> **TODO (owner):** set the effective date before publishing: `Effective date: ____`.
>
> **TODO (owner):** add the legal name and a contact address of the publisher
> (required by Google Play and the Microsoft Store): `Publisher: ____`, `Contact: ____`.

KeyNest is a free, open-source password manager. This policy describes what the
application does with your data. It is written from the source code in this
repository; if you find a difference between this text and the behaviour of the
app, please report it as a bug.

## Summary

- KeyNest has no user accounts and no KeyNest-operated server.
- KeyNest contains no advertising and sends no analytics or telemetry.
- Your vault is a KDBX file that you place where you choose. It is encrypted
  and decrypted on your device.
- Your data is not sold, rented or shared with anyone by KeyNest.

## Data stored on your device

- **Vault files.** Passwords, notes, one-time-password secrets, attachments and
  everything else you save are kept inside encrypted KDBX files at a location
  you pick: local storage, a location granted through the Android Storage
  Access Framework, or a cloud storage account of your own (see below).
- **App settings.** Preferences (theme, auto-lock and clipboard timeouts, the
  list of recently opened vaults, and similar) are stored in the app's private
  data directory. In the portable Windows build they are stored next to the
  executable.
- **Unlock credentials.** If you enable biometric or quick unlock, the
  information needed to reopen a vault is kept in the secure storage provided
  by the operating system. Fingerprint and face data are handled entirely by
  the operating system; KeyNest never receives them.
- **Cloud sign-in tokens.** If you connect a cloud storage account, the access
  tokens issued by that provider are stored on your device only.
- **Logs.** Diagnostic logs are written to the app's private storage and stay
  there unless you choose to send them (see "Diagnostic logs").
- **Website icon cache.** If you turn on website icons, downloaded icons are
  cached on your device.

## Network requests the app makes

KeyNest only connects to the network for the following purposes.

### Cloud storage you connect

Cloud synchronisation is optional. When you connect an account, KeyNest talks
directly to that provider to list, download and upload your vault files:

| Provider | Access requested |
| :--- | :--- |
| Google Drive | `drive.file` (files created or opened with KeyNest) and `drive.appdata` (the app's own hidden folder, used to find vaults stored there by earlier versions) |
| Dropbox | `files.content.read`, `files.content.write`, `files.metadata.read` |
| Microsoft OneDrive | `Files.ReadWrite`, `offline_access` |
| WebDAV (for example Nextcloud) | The server address, user name and password you enter, sent to that server only |

Vault files are uploaded in their encrypted KDBX form. Sign-in happens with the
provider itself (in the system browser or the provider's sign-in component);
KeyNest does not see your account password for Google, Dropbox or Microsoft.
Each provider processes these requests, including your IP address, under its
own privacy policy.

### GitHub (About screen)

When you open the About screen, KeyNest requests public project information
(repository details, contributors and releases) from `api.github.com`. The
request is unauthenticated and carries no information from your vault. GitHub
receives your IP address and the user agent `KeyNest-App`. Links on that screen
open in your browser.

### Website icons (off by default)

If you enable website icons in the settings, KeyNest requests an icon for the
domain of an entry's URL. The domain name is sent to Google's favicon service
(`www.google.com/s2/favicons`), and as fall-backs to DuckDuckGo
(`icons.duckduckgo.com`) and to the website itself. Only the domain is sent,
never the entry's user name, password or other fields. Leave the setting off if
you do not want these services to learn which sites you keep entries for.

### Nothing else

KeyNest does not contact any analytics, crash-reporting or advertising service.
The analytics code inherited from the upstream project is not configured in any
build of KeyNest, so no events are transmitted.

## Diagnostic logs

Logs never leave your device automatically. If you choose **Send Logs**,
KeyNest builds a report containing the app version, operating system and device
model information, and the contents of the local log files. The report is
passed through a filter that removes passwords, tokens, keys and one-time
password URIs. Logs can still contain technical details such as file names and
paths of your vaults, so review the report before sending it.

On Android and iOS the report is attached to a draft e-mail in your own mail
app, addressed to the project's support address (`moshidevs@gmail.com`);
nothing is sent until you press send. On desktop the report is shown to you so
that you can copy or share it yourself.

## Permissions

- **Camera.** Used only to scan QR codes when you add a one-time-password
  entry. Images are processed on the device and are not stored or transmitted.
- **Biometrics.** Used through the operating system to unlock a vault.
- **Network.** Used only for the requests listed above.
- **Storage.** Used to read and write the vault files and key files you select.

## Clipboard

When you copy a password or other secret, KeyNest places it on the system
clipboard and clears it again after a timeout (30 seconds by default,
configurable). On Android 13 and later the copied content is marked as
sensitive so that the system does not show it in previews. Other apps that can
read the clipboard may see the content while it is there.

## Autofill

On Android, KeyNest can act as the system autofill service. To offer matching
entries, it receives from the operating system the structure of the form being
filled (for example the app package name or website domain and the field
types). This information is matched against your unlocked vault on the device
and is not transmitted anywhere. If you choose to save a new login, it is
written to your vault.

## Children

KeyNest is a general-purpose utility and is not directed at children. It does
not knowingly collect personal information from anyone, including children.

## Changes to this policy

Changes are published in this file in the project repository. The file's
history shows every revision.

## Contact

Questions and reports: <https://github.com/MoshiNop/keynest/issues>.
For security vulnerabilities, follow [SECURITY.md](SECURITY.md).
