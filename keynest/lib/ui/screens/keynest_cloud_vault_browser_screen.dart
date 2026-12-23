// ignore_for_file: use_build_context_synchronously
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx/file_source_cloud_storage.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_client.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_sync_state.dart';
import 'package:keynest/cloud_storage/google_drive/google_drive_provider.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_state.dart';
import 'package:keynest/cloud_storage/keynest_cloud_sync_manager.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/keynest_saf_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

final _logger = Logger('KeyNestCloudVaultBrowserScreen');

class CloudVaultItem {
  CloudVaultItem({
    required this.id,
    required this.name,
    this.sizeBytes,
    this.modifiedTime,
    required this.isLinked,
    this.rawMetadata,
  });

  final String id;
  final String name;
  final int? sizeBytes;
  final DateTime? modifiedTime;
  final bool isLinked;
  final dynamic rawMetadata;

  String get formattedSize {
    if (sizeBytes == null || sizeBytes == 0) {
      return '0 B';
    }
    if (sizeBytes! < 1024) {
      return '$sizeBytes B';
    }
    if (sizeBytes! < 1024 * 1024) {
      return '${(sizeBytes! / 1024).toStringAsFixed(1)} KB';
    }
    return '${(sizeBytes! / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

class KeyNestCloudVaultBrowserScreen extends StatefulWidget {
  const KeyNestCloudVaultBrowserScreen({
    super.key,
    required this.provider,
  });

  final CloudStorageProvider provider;

  static Route<void> route(CloudStorageProvider provider) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: RouteSettings(name: '/cloud/browser/${provider.id}'),
        maxWidth: 580,
        maxHeight: 700,
        builder: (_) => KeyNestCloudVaultBrowserScreen(provider: provider),
      );
    }
    return MaterialPageRoute<void>(
      settings: RouteSettings(name: '/cloud/browser/${provider.id}'),
      builder: (_) => KeyNestCloudVaultBrowserScreen(provider: provider),
    );
  }

  static bool isValidKdbxBytes(Uint8List bytes) {
    if (bytes.length < 8) {
      return false;
    }
    final bdata = ByteData.sublistView(bytes);
    final sig1 = bdata.getUint32(0, Endian.little);
    final sig2 = bdata.getUint32(4, Endian.little);
    return sig1 == 0x9AA2D903 && (sig2 == 0xB54BFB67 || sig2 == 0xB54BFB66);
  }

  @override
  State<KeyNestCloudVaultBrowserScreen> createState() =>
      _KeyNestCloudVaultBrowserScreenState();
}

class _KeyNestCloudVaultBrowserScreenState
    extends State<KeyNestCloudVaultBrowserScreen> {
  bool _isLoading = true;
  String? _errorMessage;
  List<CloudVaultItem> _vaults = [];
  final Set<String> _selectedIds = {};
  bool _isActionRunning = false;
  KeyNestDirectoryDestination? _selectedDestination;

  @override
  void initState() {
    super.initState();
    _initDestinationDir();
    _fetchCloudVaults();
  }

  Future<void> _initDestinationDir() async {
    try {
      final dest = await _getDefaultDestination();
      if (mounted) {
        setState(() {
          _selectedDestination = dest;
        });
      }
    } catch (e) {
      _logger.warning('Failed to initialize destination directory: $e');
    }
  }

  /// After a remote vault file was deleted: turns sync off for a local vault
  /// that was mirrored to it and forgets its sync state. Otherwise the next
  /// save of that vault would silently upload the file again.
  ///
  /// [excludeVaultId] is the natively cloud-backed vault (if any) that the
  /// caller already closed and detached. Returns the number of local vaults
  /// that were detached.
  Future<int> _detachMirroredLocalVaults(
    CloudVaultItem vault,
    KdbxBloc kdbxBloc, {
    String? excludeVaultId,
  }) async {
    final ownerIds = <String>{};
    String Function(String) sanitize;
    Future<void> Function(String) clearState;
    if (widget.provider is GoogleDriveProvider) {
      final store = GoogleDriveSyncStateStore();
      sanitize = store.sanitizeVaultId;
      clearState = store.clearVaultSyncState;
      final owner = await store.findVaultIdByDriveFileId(vault.id);
      if (owner != null) {
        ownerIds.add(owner);
      }
    } else if (widget.provider is DropboxProvider) {
      final store = DropboxSyncStateStore();
      sanitize = store.sanitizeVaultId;
      clearState = store.clearVaultSyncState;
      final byPath = await store.findVaultIdByRemotePath(vault.id);
      if (byPath != null) {
        ownerIds.add(byPath);
      }
      final meta = vault.rawMetadata;
      if (meta is DropboxFileMetadata && meta.id.isNotEmpty) {
        final byId = await store.findVaultIdByDropboxFileId(meta.id);
        if (byId != null) {
          ownerIds.add(byId);
        }
      }
    } else {
      return 0;
    }

    var detached = 0;
    for (final ownerId in ownerIds) {
      // The state stores key vaults by a sanitized id; map it back to the
      // real vault uuid where the vault is open.
      final vaultId =
          kdbxBloc.openedFiles.entries
              .map((e) => e.key.uuid)
              .firstWhereOrNull((uuid) => sanitize(uuid) == ownerId) ??
          ownerId;
      if (excludeVaultId != null &&
          (vaultId == excludeVaultId || sanitize(excludeVaultId) == ownerId)) {
        continue;
      }
      await KeyNestCloudSyncManager.instance.setVaultSyncEnabled(
        widget.provider.id,
        vaultId,
        false,
      );
      await clearState(vaultId);
      detached++;
    }
    return detached;
  }

  Future<void> _fetchCloudVaults() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFiles.entries.map((e) => e.key).toList();

    try {
      final items = <CloudVaultItem>[];

      if (widget.provider is GoogleDriveProvider) {
        final google = widget.provider as GoogleDriveProvider;
        final folderId = await google.driveClient.getOrCreateKeyNestFolder(
          stateStore: google.stateStore,
        );
        final driveFiles = await google.driveClient.findFilesInFolder(folderId);

        for (final f in driveFiles) {
          if (!f.name.toLowerCase().endsWith('.kdbx')) {
            continue;
          }
          final isLinked = openedFiles.any(
            (s) =>
                s.displayName.toLowerCase() == f.name.toLowerCase() ||
                (s is FileSourceCloudStorage && s.fileInfo['id'] == f.id),
          );
          items.add(
            CloudVaultItem(
              id: f.id,
              name: f.name,
              sizeBytes: f.sizeBytes,
              modifiedTime: f.modifiedTime,
              isLinked: isLinked,
              rawMetadata: f,
            ),
          );
        }
      } else if (widget.provider is DropboxProvider) {
        final dropbox = widget.provider as DropboxProvider;
        final keyNestFiles = await dropbox.dropboxClient.listFiles(
          folderPath: '/KeyNest',
        );
        List<DropboxFileMetadata> rootFiles = const [];
        try {
          rootFiles = await dropbox.dropboxClient.listFiles(
            folderPath: '',
          );
        } catch (e) {
          _logger.fine('Listing Dropbox root skipped: $e');
        }

        final seenPaths = <String>{};
        final files = <DropboxFileMetadata>[];
        for (final f in [...keyNestFiles, ...rootFiles]) {
          if (!f.name.toLowerCase().endsWith('.kdbx')) {
            continue;
          }
          final normPath = f.pathLower.toLowerCase();
          if (seenPaths.add(normPath)) {
            files.add(f);
          }
        }

        for (final f in files) {
          final isLinked = openedFiles.any(
            (s) =>
                s.displayName.toLowerCase() == f.name.toLowerCase() ||
                (s is FileSourceCloudStorage &&
                    (s.fileInfo['path']?.toLowerCase() ==
                            f.pathLower.toLowerCase() ||
                        s.fileInfo['id']?.toLowerCase() ==
                            f.pathLower.toLowerCase())),
          );
          items.add(
            CloudVaultItem(
              id: f.pathLower,
              name: f.name,
              sizeBytes: f.size,
              modifiedTime: f.serverModified,
              isLinked: isLinked,
              rawMetadata: f,
            ),
          );
        }
      }

      if (mounted) {
        setState(() {
          _vaults = items;
          _isLoading = false;
        });
      }
    } catch (e, stack) {
      _logger.warning('Failed to fetch cloud vaults: $e', stack);
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage =
              'Could not load vaults from ${widget.provider.displayName}: $e';
        });
      }
    }
  }

  Future<void> _openSelectedInKeyNest() async {
    final selectedVaults = _vaults
        .where((v) => _selectedIds.contains(v.id))
        .toList();
    if (selectedVaults.isEmpty) {
      return;
    }

    for (final vault in selectedVaults) {
      FileSource source;
      if (widget.provider is GoogleDriveProvider) {
        source = FileSourceCloudStorage(
          provider: widget.provider,
          fileInfo: {
            'id': vault.id,
            'name': vault.name,
            'size': vault.sizeBytes?.toString(),
          },
          uuid: const Uuid().v4(),
        );
      } else {
        source = FileSourceCloudStorage(
          provider: widget.provider,
          fileInfo: {
            'id': vault.id,
            'path': vault.id,
            'name': vault.name,
          },
          uuid: const Uuid().v4(),
        );
      }

      if (mounted) {
        await Navigator.of(context).push(CredentialsScreen.route(source));
      }
    }
  }

  Future<KeyNestDirectoryDestination> _getDefaultDestination() async {
    if (KeyNestPlatform.isAndroid) {
      try {
        final extDirs = await getExternalStorageDirectories(
          type: StorageDirectory.documents,
        );
        if (extDirs != null && extDirs.isNotEmpty) {
          final dir = extDirs.first;
          if (dir.existsSync() &&
              KeyNestSafService.isDirectlyWritable(dir.path)) {
            return KeyNestDirectoryDestination(
              displayPath: dir.path,
              displayName: 'KeyNest Documents',
            );
          }
        }
      } catch (_) {}

      try {
        final ext = await getExternalStorageDirectory();
        if (ext != null &&
            ext.existsSync() &&
            KeyNestSafService.isDirectlyWritable(ext.path)) {
          return KeyNestDirectoryDestination(
            displayPath: ext.path,
            displayName: 'KeyNest Storage',
          );
        }
      } catch (_) {}
    } else if (KeyNestPlatform.isWindows ||
        KeyNestPlatform.isMacOS ||
        KeyNestPlatform.isLinux) {
      try {
        final doc = await getApplicationDocumentsDirectory();
        if (doc.existsSync()) {
          return KeyNestDirectoryDestination(
            displayPath: doc.path,
            displayName: 'Documents',
          );
        }
      } catch (_) {}
    }

    try {
      final docDir = await PathUtils().getAppDocDirectory(ensureCreated: true);
      return KeyNestDirectoryDestination(
        displayPath: docDir.path,
        displayName: 'App Storage',
      );
    } catch (_) {
      final appData = await PathUtils().getAppDataDirectory();
      return KeyNestDirectoryDestination(
        displayPath: appData.path,
        displayName: 'App Storage',
      );
    }
  }

  Future<KeyNestDirectoryDestination?> _pickDestinationDirectory({
    BuildContext? parentContext,
  }) async {
    try {
      final initialDest =
          _selectedDestination ?? await _getDefaultDestination();

      final picked = await KeyNestSafService.pickDirectory(
        initialPath: initialDest.displayPath,
        parentContext: parentContext,
      );

      if (picked != null) {
        return picked;
      }
      return null;
    } catch (e) {
      _logger.warning('Error choosing destination directory: $e');
      final ctx = parentContext ?? (mounted ? context : null);
      if (ctx != null && ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          keyNestStatusSnackBar(
            'Could not select directory: $e',
            isError: true,
          ),
        );
      }
      return null;
    }
  }

  Future<void> _confirmAndDeleteCloudVault(CloudVaultItem vault) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Cloud Vault?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to permanently delete "${vault.name}" from ${widget.provider.displayName}?',
              ),
              const SizedBox(height: 16),
              KeyNestInsetPanel(
                children: [
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.inventory2,
                    label: 'Vault:',
                    value: vault.name,
                  ),
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.storage,
                    label: 'Size:',
                    value: vault.formattedSize,
                  ),
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.cloud,
                    label: 'Location:',
                    value: widget.provider.displayName,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const KeyNestNotice(
                isInset: true,
                icon: KeyNestSymbols.warning,
                tone: KeyNestSemanticTone.error,
                message:
                    'WARNING: This action deletes the vault file directly from your cloud storage. '
                    'Depending on your cloud provider, this may be irreversible or unrecoverable through KeyNest.',
              ),
              if (vault.isLinked) ...[
                const SizedBox(height: 8),
                const KeyNestNotice(
                  isInset: true,
                  message:
                      'Note: This vault is currently open in KeyNest. Deleting it will safely close and detach the active session.',
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete from Cloud'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _isActionRunning = true);

    try {
      // 1. Delete file on cloud provider
      if (widget.provider is GoogleDriveProvider) {
        final google = widget.provider as GoogleDriveProvider;
        await google.driveClient.deleteFile(vault.id);
      } else if (widget.provider is DropboxProvider) {
        final dropbox = widget.provider as DropboxProvider;
        await dropbox.dropboxClient.deleteFile(vault.id);
      }

      // 2. If open in KeyNest, safely close active session and detach state
      final kdbxBloc = context.read<KdbxBloc>();
      final openEntry = kdbxBloc.openedFiles.entries.firstWhereOrNull((entry) {
        final s = entry.key;
        if (widget.provider is GoogleDriveProvider &&
            s is FileSourceCloudStorage) {
          return s.fileInfo['id'] == vault.id ||
              s.displayName.toLowerCase() == vault.name.toLowerCase();
        } else if (widget.provider is DropboxProvider &&
            s is FileSourceCloudStorage) {
          return s.fileInfo['path']?.toLowerCase() == vault.id.toLowerCase() ||
              s.displayName.toLowerCase() == vault.name.toLowerCase();
        }
        return false;
      });

      if (openEntry != null) {
        if (KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ==
            openEntry.value.kdbxFile) {
          KeyNestVaultScope.instance.setSelectedVault(kdbxBloc, null);
        }
        KeyNestVaultScope.instance.clearVaultFromAllTabs(openEntry.key.uuid);
        KeyNestVaultScope.instance.clearVaultFromAllTabs(
          openEntry.key.displayPath,
        );

        if (widget.provider is GoogleDriveProvider) {
          await GoogleDriveSyncStateStore().clearVaultSyncState(
            openEntry.key.uuid,
          );
        } else if (widget.provider is DropboxProvider) {
          await DropboxSyncStateStore().clearVaultSyncState(openEntry.key.uuid);
        }

        await kdbxBloc.quickUnlockStorage.removeVaultCredential(
          openEntry.key.uuid,
        );
        await KeyNestKeyFileStore.instance.removeReference(openEntry.key.uuid);
        await kdbxBloc.close(openEntry.value.kdbxFile);

        final appDataBloc = context.read<AppDataBloc>();
        await appDataBloc.update((builder, data) {
          builder.previousFiles.removeWhere(
            (f) =>
                f.uuid == openEntry.key.uuid ||
                f.isSameFileAs(openEntry.value.openedFile),
          );
        });
      }

      // 3. A local vault mirrored to this remote file must stop syncing,
      // or its next save would upload the deleted file again.
      final detached = await _detachMirroredLocalVaults(
        vault,
        kdbxBloc,
        excludeVaultId: openEntry?.key.uuid,
      );

      _selectedIds.remove(vault.id);

      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Successfully deleted "${vault.name}" from ${widget.provider.displayName}.'
              '${detached > 0 ? ' Sync was turned off for the linked local vault.' : ''}',
            ),
          ),
        );
        await _fetchCloudVaults();
      }
    } catch (e) {
      _logger.warning('Failed to delete cloud vault: $e');
      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          keyNestStatusSnackBar('Failed to delete vault: $e', isError: true),
        );
      }
    }
  }

  Future<void> _confirmAndDeleteSelectedVaults() async {
    final selectedVaults = _vaults
        .where((v) => _selectedIds.contains(v.id))
        .toList();
    if (selectedVaults.isEmpty) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Selected Vaults?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to permanently delete ${selectedVaults.length} vault${selectedVaults.length > 1 ? 's' : ''} from ${widget.provider.displayName}?',
              ),
              const SizedBox(height: 16),
              KeyNestInsetPanel(
                children: [
                  for (final v in selectedVaults)
                    KeyNestInsetFact(
                      icon: KeyNestSymbols.inventory2,
                      value: '${v.name} (${v.formattedSize})',
                    ),
                ],
              ),
              const SizedBox(height: 8),
              const KeyNestNotice(
                isInset: true,
                icon: KeyNestSymbols.warning,
                tone: KeyNestSemanticTone.error,
                message:
                    'WARNING: This action deletes the files directly from your cloud storage. '
                    'This operation cannot be undone through KeyNest.',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete from Cloud'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _isActionRunning = true);

    try {
      final kdbxBloc = context.read<KdbxBloc>();
      final appDataBloc = context.read<AppDataBloc>();
      int deletedCount = 0;
      int detachedCount = 0;

      for (final vault in selectedVaults) {
        if (widget.provider is GoogleDriveProvider) {
          final google = widget.provider as GoogleDriveProvider;
          await google.driveClient.deleteFile(vault.id);
        } else if (widget.provider is DropboxProvider) {
          final dropbox = widget.provider as DropboxProvider;
          await dropbox.dropboxClient.deleteFile(vault.id);
        }

        final openEntry = kdbxBloc.openedFiles.entries.firstWhereOrNull((
          entry,
        ) {
          final s = entry.key;
          if (widget.provider is GoogleDriveProvider &&
              s is FileSourceCloudStorage) {
            return s.fileInfo['id'] == vault.id ||
                s.displayName.toLowerCase() == vault.name.toLowerCase();
          } else if (widget.provider is DropboxProvider &&
              s is FileSourceCloudStorage) {
            return s.fileInfo['path']?.toLowerCase() ==
                    vault.id.toLowerCase() ||
                s.displayName.toLowerCase() == vault.name.toLowerCase();
          }
          return false;
        });

        if (openEntry != null) {
          if (KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ==
              openEntry.value.kdbxFile) {
            KeyNestVaultScope.instance.setSelectedVault(kdbxBloc, null);
          }
          KeyNestVaultScope.instance.clearVaultFromAllTabs(openEntry.key.uuid);
          KeyNestVaultScope.instance.clearVaultFromAllTabs(
            openEntry.key.displayPath,
          );

          if (widget.provider is GoogleDriveProvider) {
            await GoogleDriveSyncStateStore().clearVaultSyncState(
              openEntry.key.uuid,
            );
          } else if (widget.provider is DropboxProvider) {
            await DropboxSyncStateStore().clearVaultSyncState(
              openEntry.key.uuid,
            );
          }

          await kdbxBloc.quickUnlockStorage.removeVaultCredential(
            openEntry.key.uuid,
          );
          await KeyNestKeyFileStore.instance.removeReference(
            openEntry.key.uuid,
          );
          await kdbxBloc.close(openEntry.value.kdbxFile);

          await appDataBloc.update((builder, data) {
            builder.previousFiles.removeWhere(
              (f) =>
                  f.uuid == openEntry.key.uuid ||
                  f.isSameFileAs(openEntry.value.openedFile),
            );
          });
        }

        // A local vault mirrored to this remote file must stop syncing, or
        // its next save would upload the deleted file again.
        detachedCount += await _detachMirroredLocalVaults(
          vault,
          kdbxBloc,
          excludeVaultId: openEntry?.key.uuid,
        );

        _selectedIds.remove(vault.id);
        deletedCount++;
      }

      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Successfully deleted $deletedCount vault${deletedCount > 1 ? 's' : ''} from ${widget.provider.displayName}.'
              '${detachedCount > 0 ? ' Sync was turned off for $detachedCount linked local vault${detachedCount > 1 ? 's' : ''}.' : ''}',
            ),
          ),
        );
        await _fetchCloudVaults();
      }
    } catch (e) {
      _logger.warning('Failed to delete cloud vaults: $e');
      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          keyNestStatusSnackBar('Failed to delete vaults: $e', isError: true),
        );
      }
    }
  }

  Future<void> _importSelectedToLocal() async {
    final selectedVaults = _vaults
        .where((v) => _selectedIds.contains(v.id))
        .toList();
    if (selectedVaults.isEmpty) {
      return;
    }

    _selectedDestination ??= await _getDefaultDestination();
    KeyNestDirectoryDestination targetDest = _selectedDestination!;

    // Display confirmation dialog with interactive destination selection before operation begins
    final proceed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            return AlertDialog(
              title: const Text('Import to Local'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Import ${selectedVaults.length} vault${selectedVaults.length > 1 ? 's' : ''} to local storage? Original cloud vaults will not be modified or deleted.',
                    ),
                    const SizedBox(height: 16),
                    KeyNestInsetPanel(
                      children: [
                        KeyNestInsetFact(
                          icon: KeyNestSymbols.folder,
                          label: 'Destination Directory:',
                          value: targetDest.displayPath,
                          trailing: TextButton(
                            onPressed: () async {
                              final picked = await _pickDestinationDirectory(
                                parentContext: dialogCtx,
                              );
                              if (picked != null) {
                                setDialogState(() {
                                  targetDest = picked;
                                });
                                setState(() {
                                  _selectedDestination = picked;
                                });
                              }
                            },
                            child: const Text('Change'),
                          ),
                        ),
                        for (final v in selectedVaults)
                          KeyNestInsetFact(
                            icon: KeyNestSymbols.inventory2,
                            value: '${v.name} (${v.formattedSize})',
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(false),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(true),
                  child: const Text('Start Import'),
                ),
              ],
            );
          },
        );
      },
    );

    if (proceed != true) {
      return;
    }

    // Verify writability or resolve SAF permission before starting import
    if (KeyNestPlatform.isAndroid && !targetDest.isSaf) {
      final isWritable = KeyNestSafService.isDirectlyWritable(
        targetDest.displayPath,
      );
      if (!isWritable) {
        final persistedUri = await KeyNestSafService.getPersistedTreeUriForPath(
          targetDest.displayPath,
        );
        if (persistedUri != null) {
          targetDest = KeyNestDirectoryDestination(
            displayPath: targetDest.displayPath,
            treeUri: persistedUri,
            displayName: targetDest.displayName,
          );
          _selectedDestination = targetDest;
        } else {
          // Destination requires user authorization via system document tree picker
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Please authorize access to the destination folder.',
                ),
                duration: Duration(seconds: 2),
              ),
            );
          }
          final authorized = await _pickDestinationDirectory(
            parentContext: context,
          );
          if (authorized == null) {
            return;
          }
          targetDest = authorized;
          _selectedDestination = targetDest;
        }
      }
    }

    if (!targetDest.isSaf) {
      final dir = io.Directory(targetDest.displayPath);
      if (!dir.existsSync()) {
        try {
          dir.createSync(recursive: true);
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              keyNestStatusSnackBar(
                'Destination directory is inaccessible: $e',
                isError: true,
              ),
            );
          }
          return;
        }
      }
    }

    setState(() => _isActionRunning = true);

    try {
      int importedCount = 0;

      for (final vault in selectedVaults) {
        Uint8List bytes;
        if (widget.provider is GoogleDriveProvider) {
          final google = widget.provider as GoogleDriveProvider;
          bytes = await google.driveClient.downloadFile(vault.id);
        } else {
          final dropbox = widget.provider as DropboxProvider;
          final res = await dropbox.dropboxClient.downloadVault(vault.id);
          bytes = res.bytes;
        }

        if (!KeyNestCloudVaultBrowserScreen.isValidKdbxBytes(bytes)) {
          throw FormatException(
            'The downloaded file "${vault.name}" is not a valid encrypted KDBX vault.',
          );
        }

        var finalFileName = vault.name;
        bool shouldOverwrite = false;

        final exists = await KeyNestSafService.checkFileExists(
          destination: targetDest,
          fileName: finalFileName,
        );

        if (exists) {
          final choice = await showDialog<String>(
            context: context,
            barrierDismissible: false,
            builder: (ctx) => AlertDialog(
              title: const Text('File Already Exists'),
              content: Text(
                'A local vault named "$finalFileName" already exists in "${targetDest.displayName ?? p.basename(targetDest.displayPath)}". '
                'Would you like to overwrite it or save with a new name?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop('cancel'),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop('rename'),
                  child: const Text('Keep Both (Rename)'),
                ),
                ElevatedButton(
                  style: keyNestDangerButton,
                  onPressed: () => Navigator.of(ctx).pop('overwrite'),
                  child: const Text('Overwrite'),
                ),
              ],
            ),
          );

          if (choice == 'cancel' || choice == null) {
            continue;
          } else if (choice == 'rename') {
            final base = p.basenameWithoutExtension(vault.name);
            final ext = p.extension(vault.name);
            final timestamp = DateFormat(
              'yyyyMMdd_HHmmss',
            ).format(DateTime.now());
            finalFileName = '$base-$timestamp$ext';
            shouldOverwrite = false;
          } else if (choice == 'overwrite') {
            shouldOverwrite = true;
          }
        }

        final writtenIdentifierOrPath = await KeyNestSafService.writeVaultFile(
          destination: targetDest,
          fileName: finalFileName,
          bytes: bytes,
          overwrite: shouldOverwrite,
        );

        importedCount++;

        // Prompt to unlock the newly imported local file
        final FileSourceLocal localSource;
        if (targetDest.isSaf) {
          localSource = FileSourceLocal(
            FileSourceLocal.localFile(finalFileName),
            uuid: const Uuid().v4(),
            databaseName: p.basenameWithoutExtension(finalFileName),
            filePickerIdentifier: FileInfo(
              identifier: writtenIdentifierOrPath,
              persistable: true,
              uri: writtenIdentifierOrPath,
              fileName: finalFileName,
            ).toJsonString(),
          );
        } else {
          localSource = FileSourceLocal(
            FileSourceLocal.localFile(writtenIdentifierOrPath),
            uuid: const Uuid().v4(),
            databaseName: p.basenameWithoutExtension(finalFileName),
          );
        }

        try {
          final appDataBloc = context.read<AppDataBloc>();
          await appDataBloc.openedFile(
            localSource,
            name: p.basenameWithoutExtension(finalFileName),
          );
        } catch (e) {
          _logger.fine('Could not pre-register opened file in appDataBloc: $e');
        }

        if (mounted) {
          await Navigator.of(context).push(
            CredentialsScreen.route(localSource),
          );
        }
      }

      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              importedCount == 0
                  ? 'Nothing was imported.'
                  : 'Imported $importedCount vault${importedCount > 1 ? 's' : ''} to ${targetDest.displayName ?? p.basename(targetDest.displayPath)}.',
            ),
            duration: const Duration(seconds: 3),
          ),
        );
        await _fetchCloudVaults();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isActionRunning = false);
        final errorText = e is io.FileSystemException
            ? (e.osError != null ? '${e.message} (${e.osError})' : e.message)
            : e.toString();
        ScaffoldMessenger.of(context).showSnackBar(
          keyNestStatusSnackBar(
            'Failed to import vault: $errorText',
            isError: true,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final hasSelection = _selectedIds.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text('Browse ${widget.provider.displayName}'),
        actions: [
          if (hasSelection)
            IconButton(
              tooltip: 'Delete Selected from Cloud',
              icon: Icon(
                KeyNestSymbols.delete,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: _isActionRunning
                  ? null
                  : _confirmAndDeleteSelectedVaults,
            ),
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(KeyNestSymbols.refresh),
            onPressed: _isLoading ? null : _fetchCloudVaults,
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: KeyNestLoader(size: 56))
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                      keyNestPageInset,
                      8,
                      keyNestPageInset,
                      24,
                    ),
                    children: [
                      if (_errorMessage != null) ...[
                        KeyNestNotice(
                          message: _errorMessage!,
                          icon: KeyNestSymbols.error,
                          tone: KeyNestSemanticTone.error,
                        ),
                        const SizedBox(height: 16),
                      ],
                      KeyNestGroupTitle(
                        'Available Vaults (${_vaults.length})',
                        trailing: _vaults.isEmpty
                            ? null
                            : TextButton(
                                onPressed: () {
                                  setState(() {
                                    if (_selectedIds.length == _vaults.length) {
                                      _selectedIds.clear();
                                    } else {
                                      _selectedIds.addAll(
                                        _vaults.map((v) => v.id),
                                      );
                                    }
                                  });
                                },
                                child: Text(
                                  _selectedIds.length == _vaults.length
                                      ? 'Deselect All'
                                      : 'Select All',
                                ),
                              ),
                      ),
                      if (_vaults.isEmpty && _errorMessage != null)
                        // Not knowing is something else than there being none.
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: FilledButton.tonalIcon(
                              style: keyNestTonalButton(context),
                              onPressed: _fetchCloudVaults,
                              icon: const Icon(KeyNestSymbols.refresh),
                              label: const Text('Try Again'),
                            ),
                          ),
                        )
                      else if (_vaults.isEmpty)
                        KeyNestPlaceholder(
                          icon: KeyNestSymbols.folderOpen,
                          title: 'No .kdbx vault files found',
                          message:
                              'Create or upload vaults into the "KeyNest" folder in ${widget.provider.displayName}.',
                        )
                      else
                        KeyNestFieldGroup(
                          margin: EdgeInsets.zero,
                          children: [
                            for (final vault in _vaults)
                              _buildVaultRow(vault, theme, isDark),
                          ],
                        ),
                      const SizedBox(height: 16),
                      KeyNestNotice(
                        title: 'Vault Storage & Portability',
                        message:
                            '• Open from Cloud: Opens the vault directly from ${widget.provider.displayName}. Changes synchronize automatically.\n'
                            '• Import Local Copy: Downloads an independent, encrypted .kdbx copy to your device storage.',
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: keyNestPageInset,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: FilledButton.tonalIcon(
                            style: keyNestTonalButton(
                              context,
                            ).copyWith(padding: _buttonPadding),
                            icon: const Icon(KeyNestSymbols.download, size: 18),
                            label: const Text('Import to Local'),
                            onPressed: hasSelection && !_isActionRunning
                                ? _importSelectedToLocal
                                : null,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.icon(
                            style: const ButtonStyle(padding: _buttonPadding),
                            icon: _isActionRunning
                                ? const KeyNestLoader(size: 22)
                                : const Icon(KeyNestSymbols.lockOpen, size: 18),
                            label: const Text('Open in KeyNest'),
                            onPressed: hasSelection && !_isActionRunning
                                ? _openSelectedInKeyNest
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  /// Narrow, so that both buttons fit next to each other on a phone.
  static const _buttonPadding = WidgetStatePropertyAll<EdgeInsetsGeometry>(
    EdgeInsets.symmetric(horizontal: 12),
  );

  Widget _buildVaultRow(CloudVaultItem vault, ThemeData theme, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 8, 8, 8),
      child: Row(
        children: [
          Checkbox(
            value: _selectedIds.contains(vault.id),
            onChanged: (val) {
              setState(() {
                if (val == true) {
                  _selectedIds.add(vault.id);
                } else {
                  _selectedIds.remove(vault.id);
                }
              });
            },
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vault.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  'Size: ${vault.formattedSize}${vault.modifiedTime != null ? '${KeyNestPlatform.isDesktopOrWeb ? ' • ' : '\n'}Modified: ${DateFormat('MMM d, yyyy h:mm a').format(vault.modifiedTime!)}' : ''}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
                if (vault.isLinked)
                  const KeyNestStatusLine(
                    'Linked / Open',
                    icon: KeyNestSymbols.link,
                    tone: KeyNestSemanticTone.success,
                  ),
              ],
            ),
          ),
          KeyNestRowAction(
            tooltip: 'Delete from Cloud',
            icon: KeyNestSymbols.delete,
            size: keyNestRowActionSize,
            onPressed: _isActionRunning
                ? null
                : () => _confirmAndDeleteCloudVault(vault),
          ),
        ],
      ),
    );
  }
}
