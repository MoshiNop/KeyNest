# Cloud Storage

| File or folder | Contents |
| :--- | :--- |
| `cloud_storage_provider.dart` | Interface of all providers |
| `cloud_storage_bloc.dart` | Available providers and their sign-in |
| `keynest_cloud_sync_manager.dart` | Starts and coordinates synchronisation |
| `cloud_config_store.dart` | Client ids |
| `cloud_storage_helper.dart` | Encrypted storage of sign-in tokens |
| `dropbox/`, `google_drive/`, `onedrive/`, `webdav/` | Providers |

The merge engine for all providers is `dropbox/dropbox_merge_engine.dart`. See the [developer guide](../../../docs/developer-guide/cloud-integrations.md).
