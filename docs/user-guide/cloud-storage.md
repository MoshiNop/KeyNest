# Cloud Sync

KeyNest synchronises vaults through storage that you control. The provider only ever receives the encrypted file.

| Provider | Sign-in |
| :--- | :--- |
| **Google Drive** | Google account |
| **Dropbox** | Dropbox account in your browser |
| **WebDAV** | Server address, user name and password (Nextcloud, ownCloud and others) |

Folders that another app synchronises, such as Syncthing, work too: open the vault as a local file.

## Connect a provider

1. Open **Settings → Your Own Cloud** and select the provider.
2. Sign in. For Nextcloud, the address looks like `https://cloud.example.com/remote.php/dav/files/USERNAME/`. If you use two-factor login there, create an app password first.
3. Choose which vaults to synchronise. Other vaults are never uploaded.

**Browse Cloud Vaults** lists the vaults in the `KeyNest` folder of your storage. You can open a vault, import a local copy or delete it from the cloud. Local copies stay on your device.

## How it works

- You always work on a local copy, so KeyNest also works offline.
- Changes upload shortly after each save. Changes made offline follow when KeyNest is opened again. **Sync Open Vaults Now** starts a sync at any time.
- If a vault changed on two devices, KeyNest merges both versions item by item. Replaced versions stay in the item's history.
- For Google Drive and Dropbox, a backup is saved before each sync. The last 5 can be restored in the settings.

---

[User guide](README.md) • Next: [Import and export](import-export.md)
