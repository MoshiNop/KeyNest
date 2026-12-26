# Cloud Storage

The code is in [`keynest/lib/cloud_storage`](../../keynest/lib/cloud_storage/).

## Providers

| Provider | API | Sign-in |
| :--- | :--- | :--- |
| Google Drive | Drive v3, scopes `drive.file` and `drive.appdata` | Google Sign-In on mobile and web, OAuth 2.0 with PKCE on desktop |
| Dropbox | API v2 | OAuth 2.0 with PKCE |
| WebDAV | `PROPFIND`, `GET`, `PUT`, `DELETE` | Basic or Digest |
| OneDrive | Microsoft Graph | OAuth 2.0 |

OneDrive needs a Microsoft client id, which release builds do not contain. The `fdroid` build offers only WebDAV.

## Add a provider

Extend `CloudStorageProvider`, or `CloudStorageProviderClientBase` if it needs an authenticated client, and register it in `CloudStorageBloc`.

| Method | Purpose |
| :--- | :--- |
| `startAuth`, `loadSavedAuth`, `logout` | Manage the connection |
| `list`, `deleteEntity` | Browse and delete. `listVaults` builds on `list`. |
| `loadEntity`, `loadFile` | Download |
| `createEntity`, `saveEntity`, `saveFile` | Upload |

Uploads must fail when the remote file changed in the meantime (ETag, revision or version), so that no change is overwritten. Use the limits in `cloud_http_timeouts.dart` for all requests.

## Synchronisation

`KeyNestCloudSyncManager` starts a sync 800 ms after the last save, when the app goes to the background, when it resumes with unsent changes, and on request.

```mermaid
flowchart LR
    A["Compare versions"] --> B{"Changed?"}
    B -- "Local only" --> C["Upload"]
    B -- "Remote only" --> D["Download"]
    B -- "Both" --> E["Merge"] --> C
    B -- "No" --> F["Done"]
```

A lock for each vault prevents parallel syncs. Google Drive and Dropbox have their own sync engines, which store file ids, the last synchronised version and backups. The merge rules are in [KDBX and merging](kdbx-integration.md#synchronisation-merge).

---

[Documentation](../README.md) • Next: [Platform integration](platform-integration.md)
