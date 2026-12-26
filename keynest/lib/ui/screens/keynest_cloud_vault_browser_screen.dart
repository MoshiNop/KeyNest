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
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/keynest_saf_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/loc.dart';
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
  Object? _loadError;
  List<CloudVaultItem> _vaults = [];
  final Set<String> _selectedIds = {};
  bool _isActionRunning = false;
  KeyNestDirectoryDestination? _selectedDestination;
  bool _isDestinationRequested = false;

  @override
  void initState() {
    super.initState();
    _fetchCloudVaults();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isDestinationRequested) {
      _isDestinationRequested = true;
      _initDestinationDir(context.loc);
    }
  }

  Future<void> _initDestinationDir(AppLocalizations loc) async {
    try {
      final dest = await _getDefaultDestination(loc);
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
      return _detachVaultsSyncedByName(
        vault,
        kdbxBloc,
        excludeVaultId: excludeVaultId,
      );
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

  /// OneDrive and WebDAV keep no record of which local vault belongs to which
  /// file: synchronization finds the file by its name.
  Future<int> _detachVaultsSyncedByName(
    CloudVaultItem vault,
    KdbxBloc kdbxBloc, {
    String? excludeVaultId,
  }) async {
    final name = vault.name.toLowerCase();
    if (_vaults.any((v) => v.id != vault.id && v.name.toLowerCase() == name)) {
      // Another file with this name is still there to synchronize with.
      return 0;
    }
    final manager = KeyNestCloudSyncManager.instance;
    var detached = 0;
    for (final entry in kdbxBloc.openedFiles.entries) {
      final source = entry.key;
      final isNative =
          source is FileSourceCloudStorage &&
          source.provider.id == widget.provider.id;
      if (isNative ||
          source.uuid == excludeVaultId ||
          !manager.isVaultSyncEnabled(widget.provider.id, source.uuid) ||
          KeyNestCloudSyncManager.resolveRemoteVaultFilename(
                source,
              ).toLowerCase() !=
              name) {
        continue;
      }
      await manager.setVaultSyncEnabled(
        widget.provider.id,
        source.uuid,
        false,
      );
      detached++;
    }
    return detached;
  }

  Future<Uint8List> _download(CloudVaultItem vault) async {
    final provider = widget.provider;
    if (provider is GoogleDriveProvider) {
      return provider.driveClient.downloadFile(vault.id);
    }
    if (provider is DropboxProvider) {
      return (await provider.dropboxClient.downloadVault(vault.id)).bytes;
    }
    final entity = vault.rawMetadata as CloudStorageEntity;
    return (await provider.loadEntity(entity)).content;
  }

  Future<void> _deleteRemoteFile(CloudVaultItem vault) async {
    final provider = widget.provider;
    if (provider is GoogleDriveProvider) {
      await provider.driveClient.deleteFile(vault.id);
    } else if (provider is DropboxProvider) {
      await provider.dropboxClient.deleteFile(vault.id);
    } else {
      await provider.deleteEntity(vault.rawMetadata as CloudStorageEntity);
    }
  }

  /// Whether [source] is an open vault that lives in [vault] itself. Two
  /// files can have the same name, so the name only counts when the source
  /// does not say which file it is.
  bool _isOpenedFrom(FileSource source, CloudVaultItem vault) {
    if (source is! FileSourceCloudStorage ||
        source.provider.id != widget.provider.id) {
      return false;
    }
    final info = source.fileInfo;
    final known = widget.provider is DropboxProvider
        ? info['path'] ?? info['id']
        : info['id'];
    if (known == null || known.isEmpty) {
      return source.displayName.toLowerCase() == vault.name.toLowerCase();
    }
    return widget.provider is DropboxProvider
        ? known.toLowerCase() == vault.id.toLowerCase()
        : known == vault.id;
  }

  /// Deletes [vault] from the cloud, closes it if it is open and stops
  /// synchronizing local copies of it. Returns the number of those.
  Future<int> _deleteVault(CloudVaultItem vault) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final appDataBloc = context.read<AppDataBloc>();
    await _deleteRemoteFile(vault);
    // The list is not loaded again before all selected vaults are deleted.
    _vaults = _vaults.where((v) => v.id != vault.id).toList();

    final openEntry = kdbxBloc.openedFiles.entries.firstWhereOrNull(
      (entry) => _isOpenedFrom(entry.key, vault),
    );
    if (openEntry != null) {
      final source = openEntry.key;
      final scope = KeyNestVaultScope.instance;
      if (scope.getSelectedVault(kdbxBloc) == openEntry.value.kdbxFile) {
        scope.setSelectedVault(kdbxBloc, null);
      }
      scope
        ..clearVaultFromAllTabs(source.uuid)
        ..clearVaultFromAllTabs(source.displayPath);
      if (widget.provider is GoogleDriveProvider) {
        await GoogleDriveSyncStateStore().clearVaultSyncState(source.uuid);
      } else if (widget.provider is DropboxProvider) {
        await DropboxSyncStateStore().clearVaultSyncState(source.uuid);
      }
      await kdbxBloc.quickUnlockStorage.removeVaultCredential(source.uuid);
      await KeyNestKeyFileStore.instance.removeReference(source.uuid);
      await kdbxBloc.close(openEntry.value.kdbxFile);
      await appDataBloc.update((builder, data) {
        builder.previousFiles.removeWhere(
          (f) =>
              f.uuid == source.uuid ||
              f.isSameFileAs(openEntry.value.openedFile),
        );
      });
    }

    // A local vault mirrored to this remote file must stop syncing, or its
    // next save would upload the deleted file again.
    final detached = await _detachMirroredLocalVaults(
      vault,
      kdbxBloc,
      excludeVaultId: openEntry?.key.uuid,
    );
    _selectedIds.remove(vault.id);
    return detached;
  }

  Future<void> _fetchCloudVaults() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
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
      } else {
        for (final entity in await widget.provider.listVaults()) {
          items.add(
            CloudVaultItem(
              id: entity.id,
              name: entity.name ?? entity.id,
              sizeBytes: entity.sizeBytes,
              modifiedTime: entity.modified,
              isLinked: openedFiles.any(
                (s) =>
                    s is FileSourceCloudStorage &&
                    s.provider.id == widget.provider.id &&
                    s.fileInfo['id'] == entity.id,
              ),
              rawMetadata: entity,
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
          _loadError = e;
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
      } else if (vault.rawMetadata case final CloudStorageEntity entity) {
        source = widget.provider.toFileSource(
          entity,
          uuid: const Uuid().v4(),
          initialCachedContent: null,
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

  Future<KeyNestDirectoryDestination> _getDefaultDestination(
    AppLocalizations loc,
  ) async {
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
              displayName: loc.cloudBrowserKeyNestDocuments,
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
            displayName: loc.cloudBrowserKeyNestStorage,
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
            displayName: loc.cloudBrowserDocuments,
          );
        }
      } catch (_) {}
    }

    try {
      final docDir = await PathUtils().getAppDocDirectory(ensureCreated: true);
      return KeyNestDirectoryDestination(
        displayPath: docDir.path,
        displayName: loc.cloudBrowserAppStorage,
      );
    } catch (_) {
      final appData = await PathUtils().getAppDataDirectory();
      return KeyNestDirectoryDestination(
        displayPath: appData.path,
        displayName: loc.cloudBrowserAppStorage,
      );
    }
  }

  Future<KeyNestDirectoryDestination?> _pickDestinationDirectory({
    BuildContext? parentContext,
  }) async {
    final loc = context.loc;
    try {
      final initialDest =
          _selectedDestination ?? await _getDefaultDestination(loc);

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
            loc.cloudBrowserSelectDirectoryFailed(e),
            isError: true,
          ),
        );
      }
      return null;
    }
  }

  Future<void> _confirmAndDeleteCloudVault(CloudVaultItem vault) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.cloudBrowserDeleteTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.cloudBrowserDeleteMessage(
                  vault.name,
                  widget.provider.displayName,
                ),
              ),
              const SizedBox(height: 16),
              KeyNestInsetPanel(
                children: [
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.inventory2,
                    label: loc.cloudBrowserVaultLabel,
                    value: vault.name,
                  ),
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.storage,
                    label: loc.cloudBrowserSizeLabel,
                    value: vault.formattedSize,
                  ),
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.cloud,
                    label: loc.cloudBrowserLocationLabel,
                    value: widget.provider.displayName,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              KeyNestNotice(
                isInset: true,
                icon: KeyNestSymbols.warning,
                tone: KeyNestSemanticTone.error,
                message: loc.cloudBrowserDeleteWarning,
              ),
              if (vault.isLinked) ...[
                const SizedBox(height: 8),
                KeyNestNotice(
                  isInset: true,
                  message: loc.cloudBrowserDeleteOpenNote,
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.cloudBrowserDeleteFromCloud),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _isActionRunning = true);

    try {
      final detached = await _deleteVault(vault);

      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              detached > 0
                  ? loc.cloudBrowserDeletedSyncOff(
                      vault.name,
                      widget.provider.displayName,
                    )
                  : loc.cloudBrowserDeleted(
                      vault.name,
                      widget.provider.displayName,
                    ),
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
          keyNestStatusSnackBar(
            loc.cloudBrowserDeleteFailed(e),
            isError: true,
          ),
        );
      }
    }
  }

  Future<void> _confirmAndDeleteSelectedVaults() async {
    final loc = context.loc;
    final selectedVaults = _vaults
        .where((v) => _selectedIds.contains(v.id))
        .toList();
    if (selectedVaults.isEmpty) {
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.cloudBrowserDeleteSelectedTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.cloudBrowserDeleteSelectedMessage(
                  selectedVaults.length,
                  widget.provider.displayName,
                ),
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
              KeyNestNotice(
                isInset: true,
                icon: KeyNestSymbols.warning,
                tone: KeyNestSemanticTone.error,
                message: loc.cloudBrowserDeleteSelectedWarning,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.cloudBrowserDeleteFromCloud),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _isActionRunning = true);

    try {
      int deletedCount = 0;
      int detachedCount = 0;

      for (final vault in selectedVaults) {
        detachedCount += await _deleteVault(vault);
        deletedCount++;
      }

      if (mounted) {
        setState(() => _isActionRunning = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              detachedCount > 0
                  ? loc.cloudBrowserDeletedSelectedSyncOff(
                      deletedCount,
                      widget.provider.displayName,
                      detachedCount,
                    )
                  : loc.cloudBrowserDeletedSelected(
                      deletedCount,
                      widget.provider.displayName,
                    ),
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
          keyNestStatusSnackBar(
            loc.cloudBrowserDeleteSelectedFailed(e),
            isError: true,
          ),
        );
      }
    }
  }

  Future<void> _importSelectedToLocal() async {
    final loc = context.loc;
    final selectedVaults = _vaults
        .where((v) => _selectedIds.contains(v.id))
        .toList();
    if (selectedVaults.isEmpty) {
      return;
    }

    _selectedDestination ??= await _getDefaultDestination(loc);
    KeyNestDirectoryDestination targetDest = _selectedDestination!;

    // Display confirmation dialog with interactive destination selection before operation begins
    final proceed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            return AlertDialog(
              title: Text(loc.cloudBrowserImportToLocal),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.cloudBrowserImportMessage(selectedVaults.length),
                    ),
                    const SizedBox(height: 16),
                    KeyNestInsetPanel(
                      children: [
                        KeyNestInsetFact(
                          icon: KeyNestSymbols.folder,
                          label: loc.cloudBrowserDestinationLabel,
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
                            child: Text(loc.cloudBrowserChangeDestination),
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
                  child: Text(loc.cancel),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(dialogCtx).pop(true),
                  child: Text(loc.cloudBrowserStartImport),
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
              SnackBar(
                content: Text(loc.cloudBrowserAuthorizeFolder),
                duration: const Duration(seconds: 2),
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
                loc.cloudBrowserDirectoryInaccessible(e),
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
        final bytes = await _download(vault);

        if (!KeyNestCloudVaultBrowserScreen.isValidKdbxBytes(bytes)) {
          throw FormatException(
            loc.cloudBrowserInvalidDownload(vault.name),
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
              title: Text(loc.cloudBrowserFileExistsTitle),
              content: Text(
                loc.cloudBrowserFileExistsMessage(
                  finalFileName,
                  targetDest.displayName ?? p.basename(targetDest.displayPath),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop('cancel'),
                  child: Text(loc.cancel),
                ),
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop('rename'),
                  child: Text(loc.cloudBrowserKeepBoth),
                ),
                ElevatedButton(
                  style: keyNestDangerButton,
                  onPressed: () => Navigator.of(ctx).pop('overwrite'),
                  child: Text(loc.cloudBrowserOverwrite),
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
                  ? loc.cloudBrowserNothingImported
                  : loc.cloudBrowserImported(
                      importedCount,
                      targetDest.displayName ??
                          p.basename(targetDest.displayPath),
                    ),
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
            loc.cloudBrowserImportFailed(errorText),
            isError: true,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final hasSelection = _selectedIds.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.cloudBrowserTitle(widget.provider.displayName)),
        actions: [
          if (hasSelection)
            IconButton(
              tooltip: loc.cloudBrowserDeleteSelected,
              icon: Icon(
                KeyNestSymbols.delete,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: _isActionRunning
                  ? null
                  : _confirmAndDeleteSelectedVaults,
            ),
          IconButton(
            tooltip: loc.commonRefresh,
            icon: const Icon(KeyNestSymbols.refresh),
            onPressed: _isLoading ? null : _fetchCloudVaults,
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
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
                      if (_loadError case final error?) ...[
                        KeyNestNotice(
                          message: loc.cloudBrowserLoadFailed(
                            widget.provider.displayName,
                            error,
                          ),
                          icon: KeyNestSymbols.error,
                          tone: KeyNestSemanticTone.error,
                        ),
                        const SizedBox(height: 16),
                      ],
                      KeyNestGroupTitle(
                        loc.cloudBrowserAvailableVaults(_vaults.length),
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
                                      ? loc.commonDeselectAll
                                      : loc.commonSelectAll,
                                ),
                              ),
                      ),
                      if (_vaults.isEmpty && _loadError != null)
                        // Not knowing is something else than there being none.
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: FilledButton.tonalIcon(
                              style: keyNestTonalButton(context),
                              onPressed: _fetchCloudVaults,
                              icon: const Icon(KeyNestSymbols.refresh),
                              label: Text(loc.commonTryAgain),
                            ),
                          ),
                        )
                      else if (_vaults.isEmpty)
                        KeyNestPlaceholder(
                          icon: KeyNestSymbols.folderOpen,
                          title: loc.cloudBrowserEmptyTitle,
                          message: loc.cloudBrowserEmptyMessage(
                            widget.provider.displayName,
                          ),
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
                        title: loc.cloudBrowserInfoTitle,
                        message: loc.cloudBrowserInfoMessage(
                          widget.provider.displayName,
                        ),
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
                            label: Text(loc.cloudBrowserImportToLocal),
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
                            label: Text(loc.cloudBrowserOpenInKeyNest),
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
    final loc = context.loc;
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
                  [
                    loc.cloudBrowserSize(vault.formattedSize),
                    if (vault.modifiedTime case final modified?)
                      loc.cloudBrowserModified(
                        DateFormat(
                          'MMM d, yyyy h:mm a',
                        ).format(modified.toLocal()),
                      ),
                  ].join(KeyNestPlatform.isDesktopOrWeb ? ' • ' : '\n'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
                if (vault.isLinked)
                  KeyNestStatusLine(
                    loc.cloudBrowserLinked,
                    icon: KeyNestSymbols.link,
                    tone: KeyNestSemanticTone.success,
                  ),
              ],
            ),
          ),
          KeyNestRowAction(
            tooltip: loc.cloudBrowserDeleteFromCloud,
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
