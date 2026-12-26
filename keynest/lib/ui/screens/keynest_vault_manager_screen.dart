// ignore_for_file: use_build_context_synchronously, always_put_control_body_on_new_line, unawaited_futures
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx/file_source_cloud_storage.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_sync_state.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_engine.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_state.dart';
import 'package:keynest/cloud_storage/keynest_cloud_sync_manager.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_dispose_scope.dart';
import 'package:keynest/ui/widgets/keynest_key_file_creation_section.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/ui/widgets/keynest_vault_sync.dart';
import 'package:keynest/ui/widgets/password_input_field.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/kdbx_snapshot.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:macos_secure_bookmarks/macos_secure_bookmarks.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';

final _logger = Logger('keynest_vault_manager');

/// Dedicated screen for managing multiple KDBX vaults and their native folder hierarchies.
class KeyNestVaultManagerScreen extends StatefulWidget {
  const KeyNestVaultManagerScreen({super.key});

  static Route<KdbxGroup?> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<KdbxGroup?>(
        settings: const RouteSettings(name: '/vault_manager'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (_) => const KeyNestVaultManagerScreen(),
      );
    }
    return KeyNestPageRoute<KdbxGroup?>(
      settings: const RouteSettings(name: '/vault_manager'),
      builder: (_) => const KeyNestVaultManagerScreen(),
    );
  }

  @override
  State<KeyNestVaultManagerScreen> createState() =>
      _KeyNestVaultManagerScreenState();
}

class _KeyNestVaultManagerScreenState extends State<KeyNestVaultManagerScreen> {
  final Set<String> _collapsedVaults = {};
  final Set<String> _collapsedFolders = {};
  bool _isProcessing = false;

  String _getStorageBadge(FileSource source) {
    if (source is FileSourceLocal) {
      return source.filePickerIdentifier != null
          ? 'SAF'
          : context.loc.vaultManagerBadgeLocal;
    }
    if (source is FileSourceCloudStorage) {
      return source.provider.displayName.toUpperCase();
    }
    return context.loc.vaultManagerBadgeVault;
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFiles.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.vaultManagerTitle),
        actions: [
          IconButton(
            icon: const Icon(KeyNestSymbols.sync),
            tooltip: loc.vaultManagerSyncAll,
            onPressed: openedFiles.isEmpty || _isProcessing
                ? null
                : () => _syncAllVaults(context, kdbxBloc),
          ),
          IconButton(
            icon: const Icon(KeyNestSymbols.addBox),
            tooltip: loc.vaultManagerAddOrOpen,
            onPressed: _isProcessing ? null : () => _showAddVaultSheet(context),
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: _isProcessing
          ? const Center(child: KeyNestLoader(size: 56))
          : openedFiles.isEmpty
          ? _buildEmptyState(context)
          : ListView(
              padding: EdgeInsets.fromLTRB(
                keyNestPageInset,
                8,
                keyNestPageInset,
                24,
              ),
              children: [
                _buildTopActionsBar(context, kdbxBloc),
                const SizedBox(height: 20),
                KeyNestGroupTitle(
                  openedFiles.length == 1
                      ? loc.vaultManagerOpenVaultGroup
                      : loc.vaultManagerOpenVaultsGroup(openedFiles.length),
                  trailing: TextButton(
                    onPressed: () {
                      KeyNestVaultScope.instance.setSelectedVault(
                        kdbxBloc,
                        null,
                      );
                      KeyNestVaultScope.instance.setActiveTab(0);
                      Navigator.of(context).pop(null);
                    },
                    child: Text(loc.vaultManagerShowAllEntries),
                  ),
                ),
                ...openedFiles.map((fileEntry) {
                  return _buildVaultCard(
                    context: context,
                    isDark: isDark,
                    fileEntry: fileEntry,
                    kdbxBloc: kdbxBloc,
                    totalVaultsCount: openedFiles.length,
                  );
                }),
              ],
            ),
    );
  }

  Widget _buildTopActionsBar(BuildContext context, KdbxBloc kdbxBloc) {
    final loc = context.loc;
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _showCreateVaultDialog(context, kdbxBloc),
            icon: const Icon(KeyNestSymbols.add, size: 18),
            label: Text(loc.vaultManagerNewVault),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: FilledButton.tonalIcon(
            style: keyNestTonalButton(context),
            onPressed: () => _openExistingVault(context),
            icon: const Icon(KeyNestSymbols.folderOpen, size: 18),
            label: Text(loc.vaultManagerOpenVault),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) => KeyNestPlaceholder(
    icon: KeyNestSymbols.inventory2,
    title: context.loc.vaultManagerEmptyTitle,
    message: context.loc.vaultManagerEmptyMessage,
    action: _buildTopActionsBar(context, context.read<KdbxBloc>()),
  );

  Widget _buildVaultCard({
    required BuildContext context,
    required bool isDark,
    required MapEntry<FileSource, KdbxOpenedFile> fileEntry,
    required KdbxBloc kdbxBloc,
    required int totalVaultsCount,
  }) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final fileSource = fileEntry.key;
    final openedFile = fileEntry.value;
    final kdbxFile = openedFile.kdbxFile;
    final rootGroup = kdbxFile.body.rootGroup;

    final vaultName = KeyNestVaultScope.cleanVaultName(kdbxBloc, kdbxFile);

    final isCollapsed = _collapsedVaults.contains(fileSource.uuid);
    final totalEntries = rootGroup
        .getAllEntries()
        .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
        .length;
    final allGroups = rootGroup
        .getAllGroups()
        .where(
          (g) =>
              g != rootGroup && !KeyNestItemTypeHelper.isTrashOrRecycleBin(g),
        )
        .length;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: KeyNestSurfaceCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
              onTap: () {
                setState(() {
                  if (isCollapsed) {
                    _collapsedVaults.remove(fileSource.uuid);
                  } else {
                    _collapsedVaults.add(fileSource.uuid);
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                child: Row(
                  children: [
                    KeyNestTileIcon(
                      icon: KeyNestSymbols.inventory2,
                      color: isDark && openedFile.openedFile.color != null
                          ? Color.lerp(
                              openedFile.openedFile.color,
                              Colors.white,
                              0.4,
                            )
                          : openedFile.openedFile.color,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vaultName,
                            style: theme.textTheme.titleMedium,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            loc.vaultManagerVaultContents(
                              totalEntries,
                              allGroups,
                            ),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: KeyNestTokens.textSecondaryFor(isDark),
                            ),
                          ),
                          Text(
                            fileSource.friendlyLocation,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: KeyNestTokens.textTertiaryFor(isDark),
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            softWrap: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: KeyNestStatusBadge.compact(
                            label: _getStorageBadge(fileSource),
                            containerColor: KeyNestTokens.hover(isDark),
                            contentColor: KeyNestTokens.textSecondaryFor(
                              isDark,
                            ),
                            textStyle: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 11,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: isCollapsed
                                  ? loc.vaultManagerExpand
                                  : loc.vaultManagerCollapse,
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints.tightFor(
                                width: keyNestRowActionSize,
                                height: keyNestRowActionSize,
                              ),
                              icon: Icon(
                                isCollapsed
                                    ? KeyNestSymbols.expandMore
                                    : KeyNestSymbols.expandLess,
                                color: KeyNestTokens.textSecondaryFor(isDark),
                                size: 22,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isCollapsed) {
                                    _collapsedVaults.remove(fileSource.uuid);
                                  } else {
                                    _collapsedVaults.add(fileSource.uuid);
                                  }
                                });
                              },
                            ),
                            KeyNestPopupMenuButton<_VaultAction>(
                              icon: const Icon(
                                KeyNestSymbols.moreVert,
                                size: 18,
                              ),
                              padding: EdgeInsets.zero,
                              tooltip: loc.vaultManagerVaultOptions,
                              onSelected: (action) => _handleVaultAction(
                                context,
                                action,
                                fileEntry,
                                kdbxBloc,
                                totalVaultsCount,
                              ),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: _VaultAction.addRootFolder,
                                  child: ListTile(
                                    dense: true,
                                    leading: const Icon(
                                      KeyNestSymbols.createNewFolder,
                                    ),
                                    title: Text(loc.vaultManagerAddRootFolder),
                                  ),
                                ),
                                PopupMenuItem(
                                  value: _VaultAction.syncVault,
                                  child: ListTile(
                                    dense: true,
                                    leading: const Icon(KeyNestSymbols.sync),
                                    title: Text(loc.vaultManagerSyncVault),
                                  ),
                                ),
                                PopupMenuItem(
                                  value: _VaultAction.filterEntries,
                                  child: ListTile(
                                    dense: true,
                                    leading: const Icon(
                                      KeyNestSymbols.filterList,
                                    ),
                                    title: Text(loc.vaultManagerFilterToVault),
                                  ),
                                ),
                                if (fileSource is FileSourceLocal)
                                  PopupMenuItem(
                                    value: _VaultAction.moveVault,
                                    child: ListTile(
                                      dense: true,
                                      leading: const Icon(
                                        KeyNestSymbols.driveFileMove,
                                      ),
                                      title: Text(loc.vaultManagerMoveVault),
                                    ),
                                  ),
                                const PopupMenuDivider(),
                                PopupMenuItem(
                                  value: _VaultAction.closeVault,
                                  child: ListTile(
                                    dense: true,
                                    leading: const Icon(KeyNestSymbols.lock),
                                    title: Text(loc.vaultManagerCloseOrLock),
                                  ),
                                ),
                                PopupMenuItem(
                                  value: _VaultAction.disconnectVault,
                                  child: ListTile(
                                    dense: true,
                                    leading: Icon(
                                      KeyNestSymbols.linkOff,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                                    title: Text(
                                      loc.vaultManagerDisconnectOrRemove,
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.error,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Collapsible Folder Hierarchy
            if (!isCollapsed) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 8, 0),
                child: KeyNestTitleLine(
                  title: Text(
                    loc.vaultManagerFolders,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                  action: TextButton.icon(
                    icon: const Icon(KeyNestSymbols.add, size: 18),
                    label: Text(loc.vaultManagerNewFolderButton),
                    onPressed: () => _promptCreateSubfolder(
                      context,
                      kdbxFile,
                      rootGroup,
                      kdbxBloc,
                    ),
                  ),
                ),
              ),
              if (rootGroup.groups.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Text(
                    loc.vaultManagerNoSubfolders,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                )
              else
                ...KeyNestItemTypeHelper.sortGroupsWithTrashLast(
                  rootGroup.groups,
                ).map(
                  (group) => _buildGroupNode(
                    context: context,
                    isDark: isDark,
                    group: group,
                    kdbxFile: kdbxFile,
                    kdbxBloc: kdbxBloc,
                    depth: 0,
                  ),
                ),
              const SizedBox(height: 6),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildGroupNode({
    required BuildContext context,
    required bool isDark,
    required KdbxGroup group,
    required KdbxFile kdbxFile,
    required KdbxBloc kdbxBloc,
    required int depth,
  }) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final groupUuid = group.uuid.uuid;
    final isFolderCollapsed = _collapsedFolders.contains(groupUuid);
    final hasSubgroups = group.groups.isNotEmpty;
    final isRecycleBin = kdbxFile.recycleBin == group;
    final isInsideTrash =
        !isRecycleBin && KeyNestItemTypeHelper.isTrashOrRecycleBin(group);
    final storedName = group.name.get();
    // The kdbx package gives the folder this name.
    final groupName = isRecycleBin && storedName == 'Trash'
        ? loc.vaultManagerTrash
        : storedName ?? loc.commonFolder;
    final entriesCount = group.entries.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: () {
            KeyNestVaultScope.instance.setSelectedVaultAndFolder(
              kdbxBloc,
              kdbxFile,
              group,
              targetTab: 0,
            );
            Navigator.of(context).pop(group);
          },
          child: Padding(
            padding: EdgeInsets.only(
              left:
                  (KeyNestPlatform.isDesktopOrWeb ? 2.0 : 6.0) + (depth * 20.0),
              right: 8.0,
            ),
            child: Row(
              children: [
                if (hasSubgroups)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        if (isFolderCollapsed) {
                          _collapsedFolders.remove(groupUuid);
                        } else {
                          _collapsedFolders.add(groupUuid);
                        }
                      });
                    },
                    child: SizedBox(
                      width: 32,
                      height: keyNestRowActionSize,
                      child: Icon(
                        isFolderCollapsed
                            ? KeyNestSymbols.chevronRight
                            : KeyNestSymbols.expandMore,
                        size: 20,
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                    ),
                  )
                else
                  SizedBox(width: 32, height: keyNestRowActionSize),
                Icon(
                  isRecycleBin
                      ? KeyNestSymbols.delete
                      : hasSubgroups && !isFolderCollapsed
                      ? KeyNestSymbols.folderOpen
                      : KeyNestSymbols.folder,
                  size: 20,
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    groupName,
                    style: theme.textTheme.bodyMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (entriesCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Text(
                      '$entriesCount',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: KeyNestTokens.textTertiaryFor(isDark),
                      ),
                    ),
                  ),
                KeyNestPopupMenuButton<_FolderAction>(
                  icon: const Icon(KeyNestSymbols.moreVert, size: 18),
                  padding: EdgeInsets.zero,
                  onSelected: (action) => _handleFolderAction(
                    context,
                    action,
                    group,
                    kdbxFile,
                    kdbxBloc,
                  ),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: _FolderAction.viewEntries,
                      child: ListTile(
                        dense: true,
                        leading: const Icon(KeyNestSymbols.filterList),
                        title: Text(loc.vaultManagerViewEntries),
                      ),
                    ),
                    if (isInsideTrash) ...[
                      PopupMenuItem(
                        value: _FolderAction.restore,
                        child: ListTile(
                          dense: true,
                          leading: const Icon(KeyNestSymbols.restoreFromTrash),
                          title: Text(loc.vaultManagerRestoreFolder),
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: _FolderAction.deletePermanently,
                        child: ListTile(
                          dense: true,
                          leading: Icon(
                            KeyNestSymbols.deleteForever,
                            color: Theme.of(context).colorScheme.error,
                          ),
                          title: Text(
                            loc.vaultManagerPermanentlyDelete,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      ),
                    ] else if (!isRecycleBin) ...[
                      PopupMenuItem(
                        value: _FolderAction.addSubfolder,
                        child: ListTile(
                          dense: true,
                          leading: const Icon(KeyNestSymbols.createNewFolder),
                          title: Text(loc.vaultManagerAddSubfolder),
                        ),
                      ),
                      PopupMenuItem(
                        value: _FolderAction.rename,
                        child: ListTile(
                          dense: true,
                          leading: const Icon(KeyNestSymbols.edit),
                          title: Text(loc.commonRename),
                        ),
                      ),
                      PopupMenuItem(
                        value: _FolderAction.moveFolder,
                        child: ListTile(
                          dense: true,
                          leading: const Icon(KeyNestSymbols.driveFileMove),
                          title: Text(loc.vaultManagerMoveFolder),
                        ),
                      ),
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: _FolderAction.delete,
                        child: ListTile(
                          dense: true,
                          leading: Icon(
                            KeyNestSymbols.delete,
                            color: Theme.of(context).colorScheme.error,
                          ),
                          title: Text(
                            loc.vaultManagerDeleteFolder,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      ),
                    ] else if (isRecycleBin &&
                        (group.entries.isNotEmpty ||
                            group.groups.isNotEmpty)) ...[
                      const PopupMenuDivider(),
                      PopupMenuItem(
                        value: _FolderAction.emptyTrash,
                        child: ListTile(
                          dense: true,
                          leading: Icon(
                            KeyNestSymbols.deleteSweep,
                            color: Theme.of(context).colorScheme.error,
                          ),
                          title: Text(
                            loc.vaultManagerEmptyTrash,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        if (hasSubgroups && !isFolderCollapsed)
          ...KeyNestItemTypeHelper.sortGroupsWithTrashLast(group.groups).map(
            (child) => _buildGroupNode(
              context: context,
              isDark: isDark,
              group: child,
              kdbxFile: kdbxFile,
              kdbxBloc: kdbxBloc,
              depth: depth + 1,
            ),
          ),
      ],
    );
  }

  // Vault Actions
  Future<void> _handleVaultAction(
    BuildContext context,
    _VaultAction action,
    MapEntry<FileSource, KdbxOpenedFile> fileEntry,
    KdbxBloc kdbxBloc,
    int totalVaultsCount,
  ) async {
    final kdbxFile = fileEntry.value.kdbxFile;
    switch (action) {
      case _VaultAction.addRootFolder:
        await _promptCreateSubfolder(
          context,
          kdbxFile,
          kdbxFile.body.rootGroup,
          kdbxBloc,
        );
        break;
      case _VaultAction.syncVault:
        await _syncSingleVault(context, fileEntry, kdbxBloc);
        break;
      case _VaultAction.filterEntries:
        KeyNestVaultScope.instance.setSelectedVaultAndFolder(
          kdbxBloc,
          kdbxFile,
          kdbxFile.body.rootGroup,
          targetTab: 0,
        );
        Navigator.of(context).pop(kdbxFile.body.rootGroup);
        break;
      case _VaultAction.moveVault:
        await _handleMoveVault(context, fileEntry, kdbxBloc);
        break;
      case _VaultAction.closeVault:
        await _closeVaultWithConfirmation(
          context,
          fileEntry,
          kdbxBloc,
          totalVaultsCount,
        );
        break;
      case _VaultAction.disconnectVault:
        await _disconnectVaultWithConfirmation(
          context,
          fileEntry,
          kdbxBloc,
          totalVaultsCount,
        );
        break;
    }
  }

  /// The vault as it is stored right now.
  Future<Uint8List> _storedBytes(
    FileSourceLocal fileSource,
    KdbxFile kdbxFile,
  ) async {
    final last = fileSource.lastContent?.content;
    if (last != null && last.isNotEmpty) {
      return last;
    }
    final stored = (await fileSource.content().last).content;
    return stored.isNotEmpty ? stored : await takeKdbxSnapshot(kdbxFile);
  }

  Future<bool> _confirmMove(
    BuildContext context, {
    required String vaultName,
    required String from,
    String? to,
  }) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.vaultManagerMoveVault),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              to != null
                  ? loc.vaultManagerMoveConfirm
                  : loc.vaultManagerMoveChooseNext,
            ),
            const SizedBox(height: 16),
            KeyNestInsetPanel(
              children: [
                KeyNestInsetFact(
                  icon: KeyNestSymbols.inventory2,
                  value: vaultName,
                ),
                KeyNestInsetFact(
                  icon: KeyNestSymbols.folder,
                  value: from,
                  label: loc.vaultManagerCurrentLocation,
                ),
                if (to != null)
                  KeyNestInsetFact(
                    icon: KeyNestSymbols.driveFileMove,
                    value: to,
                    label: loc.vaultManagerNewDestination,
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              to != null
                  ? loc.vaultManagerMoveVault
                  : loc.vaultManagerChooseLocation,
            ),
          ),
        ],
      ),
    );

    return confirmed ?? false;
  }

  Future<void> _handleMoveVault(
    BuildContext context,
    MapEntry<FileSource, KdbxOpenedFile> fileEntry,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final fileSource = fileEntry.key;
    if (fileSource is! FileSourceLocal) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.vaultManagerMoveOnlyLocal),
        ),
      );
      return;
    }

    final openedFile = fileEntry.value;
    final kdbxFile = openedFile.kdbxFile;
    final vaultName = KeyNestVaultScope.cleanVaultName(kdbxBloc, kdbxFile);
    final currentFriendly = fileSource.friendlyLocation;

    // Check if sync is actively running for this vault
    final syncInfoGD = KeyNestCloudSyncManager.instance.getVaultSyncInfo(
      'GoogleDriveProvider',
      fileSource.uuid,
    );
    final syncInfoDB = KeyNestCloudSyncManager.instance.getVaultSyncInfo(
      'DropboxProvider',
      fileSource.uuid,
    );
    if (syncInfoGD.status == KeyNestSyncStatus.syncing ||
        syncInfoDB.status == KeyNestSyncStatus.syncing) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.vaultManagerMoveWhileSyncing),
        ),
      );
      return;
    }

    // Ensure all pending saves have completed
    await kdbxBloc.waitForPendingSaves();

    final defaultFileName =
        fileSource.displayNameFromPath.toLowerCase().endsWith(
          AppConstants.kdbxExtension,
        )
        ? fileSource.displayNameFromPath
        : '${fileSource.displayNameFromPath}${AppConstants.kdbxExtension}';

    FileInfo? chosenAndroidFileInfo;
    String? chosenDesktopPath;
    String chosenFriendlyLocation;

    try {
      if (KeyNestPlatform.isAndroid || KeyNestPlatform.isIOS) {
        // Ask before the system dialog: that one creates the file at once, and
        // cancelling afterwards would leave it behind.
        if (!await _confirmMove(
          context,
          vaultName: vaultName,
          from: currentFriendly,
        )) {
          return;
        }
        final bytes = await _storedBytes(fileSource, kdbxFile);
        final info = await FilePickerWritable().openFileForCreate(
          fileName: defaultFileName,
          // The real contents right away: the user may pick the file the vault
          // is in already.
          writer: (file) => file.writeAsBytes(bytes, flush: true),
        );
        if (info == null) {
          return;
        }
        chosenAndroidFileInfo = info;

        // Check if destination is same as source
        if (fileSource.filePickerIdentifier != null &&
            (info.identifier == fileSource.filePickerIdentifier ||
                info.uri == fileSource.filePickerInfo?.uri)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.vaultManagerMoveSameDestination),
            ),
          );
          return;
        }

        final dummyFs = FileSourceLocal(
          FileSourceLocal.localFile(info.fileName ?? defaultFileName),
          uuid: 'temp',
          filePickerIdentifier: info.toJsonString(),
        );
        chosenFriendlyLocation = dummyFs.friendlyLocation;
      } else {
        // Desktop (Windows / Linux)
        String? chosenDir;
        try {
          chosenDir = await getDirectoryPath(
            confirmButtonText: loc.vaultManagerSelectDestinationFolder,
          );
        } catch (_) {}

        if (chosenDir == null || chosenDir.isEmpty) {
          final typeGroup = XTypeGroup(
            label: loc.vaultManagerFileType,
            extensions: const ['kdbx'],
          );
          final saveFile = await getSaveLocation(
            suggestedName: defaultFileName,
            acceptedTypeGroups: [typeGroup],
          );
          if (saveFile == null) {
            return;
          }
          chosenDesktopPath = saveFile.path;
        } else {
          chosenDesktopPath = p.join(chosenDir, defaultFileName);
        }

        // Check if destination is same as source
        if (p.canonicalize(chosenDesktopPath) ==
            p.canonicalize(fileSource.file.path)) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(loc.vaultManagerMoveSameDestination),
            ),
          );
          return;
        }

        // Collision check
        final destIoFile = io.File(chosenDesktopPath);
        if (destIoFile.existsSync()) {
          final confirmOverwrite = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(loc.vaultManagerFileExistsTitle),
              content: Text(
                loc.vaultManagerFileExistsMessage(
                  p.basename(destIoFile.path),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(loc.cancel),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: Text(loc.vaultManagerOverwrite),
                ),
              ],
            ),
          );
          if (confirmOverwrite != true) {
            return;
          }
        }

        final dummyFs = FileSourceLocal(
          FileSourceLocal.localFile(chosenDesktopPath),
          uuid: 'temp',
        );
        chosenFriendlyLocation = dummyFs.friendlyLocation;
      }
    } catch (e) {
      _logger.warning('Failed during destination selection: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(loc.vaultManagerSelectDestinationFailed(e))),
      );
      return;
    }

    if (chosenAndroidFileInfo == null &&
        !await _confirmMove(
          context,
          vaultName: vaultName,
          from: currentFriendly,
          to: chosenFriendlyLocation,
        )) {
      return;
    }

    setState(() => _isProcessing = true);

    try {
      await kdbxBloc.waitForPendingSaves();

      final bytesToMove = await _storedBytes(fileSource, kdbxFile);

      FileSourceLocal newSource;
      if (chosenAndroidFileInfo != null) {
        final identifier = chosenAndroidFileInfo.identifier;
        await FileSourceLocal.createFileInNewTempDirectory(
          defaultFileName,
          (tempFile) async {
            await tempFile.writeAsBytes(bytesToMove, flush: true);
            await FilePickerWritable().writeFileWithIdentifier(
              identifier,
              tempFile,
            );
          },
        );

        // Verify destination file before touching source
        final readBack = await FilePickerWritable().readFile(
          identifier: identifier,
          reader: (info, file) async => await file.readAsBytes(),
        );

        if (readBack.isEmpty ||
            !GoogleDriveSyncEngine.isValidKdbxBytes(
              Uint8List.fromList(readBack),
            )) {
          throw Exception(loc.vaultManagerMoveIntegrityFailed);
        }

        newSource = FileSourceLocal(
          FileSourceLocal.localFile(
            chosenAndroidFileInfo.fileName ?? defaultFileName,
          ),
          databaseName: fileSource.databaseName,
          uuid: fileSource.uuid,
          filePickerIdentifier: chosenAndroidFileInfo.toJsonString(),
        );
      } else if (chosenDesktopPath != null) {
        final destFile = io.File(chosenDesktopPath);
        if (!destFile.parent.existsSync()) {
          destFile.parent.createSync(recursive: true);
        }
        await destFile.writeAsBytes(bytesToMove, flush: true);

        // Verify destination file before touching source
        if (!destFile.existsSync() || destFile.lengthSync() == 0) {
          throw Exception(loc.vaultManagerMoveNotCreated);
        }
        final destBytes = await destFile.readAsBytes();
        if (!GoogleDriveSyncEngine.isValidKdbxBytes(destBytes)) {
          throw Exception(loc.vaultManagerMoveInvalidKdbx);
        }

        String? macOsBookmark;
        if (KeyNestPlatform.isMacOS) {
          macOsBookmark = await SecureBookmarks().bookmark(destFile);
        }

        newSource = FileSourceLocal(
          FileSourceLocal.localFile(chosenDesktopPath),
          databaseName: fileSource.databaseName,
          uuid: fileSource.uuid,
          macOsSecureBookmark: macOsBookmark,
        );
      } else {
        throw Exception(loc.vaultManagerMoveNoPath);
      }

      // Update active backing reference in KdbxBloc & AppDataBloc
      await kdbxBloc.replaceFileSource(fileSource, newSource);

      // Delete old source file ONLY after destination verification has succeeded
      // Documents opened through the system picker cannot be deleted by an
      // app: what lies at the path is only our copy of them.
      var isOriginalKept = fileSource.filePickerIdentifier != null;
      try {
        if (fileSource.file.existsSync()) {
          await fileSource.file.delete();
        }
      } catch (e) {
        isOriginalKept = true;
        _logger.warning('Could not delete old source file after move: $e');
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isOriginalKept
                ? loc.vaultManagerMovedOriginalKept(
                    chosenFriendlyLocation,
                    currentFriendly,
                  )
                : loc.vaultManagerMoved(chosenFriendlyLocation),
          ),
          duration: Duration(seconds: isOriginalKept ? 10 : 4),
        ),
      );
    } catch (e, stack) {
      _logger.severe('Failed to move vault: $e', e, stack);
      ScaffoldMessenger.of(context).showSnackBar(
        keyNestStatusSnackBar(loc.vaultManagerMoveFailed(e), isError: true),
      );
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _syncSingleVault(
    BuildContext context,
    MapEntry<FileSource, KdbxOpenedFile> fileEntry,
    KdbxBloc kdbxBloc,
  ) => _sync(context, kdbxBloc, [fileEntry.value]);

  Future<void> _syncAllVaults(BuildContext context, KdbxBloc kdbxBloc) =>
      _sync(context, kdbxBloc);

  Future<void> _sync(
    BuildContext context,
    KdbxBloc kdbxBloc, [
    List<KdbxOpenedFile>? files,
  ]) async {
    setState(() => _isProcessing = true);
    try {
      await keyNestSyncOpenVaults(context, kdbxBloc, files: files);
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _closeVaultWithConfirmation(
    BuildContext context,
    MapEntry<FileSource, KdbxOpenedFile> fileEntry,
    KdbxBloc kdbxBloc,
    int totalVaultsCount,
  ) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.vaultManagerCloseTitle),
        content: Text(
          loc.vaultManagerCloseMessage(fileEntry.key.displayName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.vaultManagerClose),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isProcessing = true);
      try {
        await kdbxBloc.saveFile(fileEntry.value.kdbxFile);
        await kdbxBloc.close(fileEntry.value.kdbxFile);

        if (totalVaultsCount <= 1 && mounted) {
          Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
            LockedScreen.route(),
            (_) => false,
          );
        } else if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                loc.vaultManagerClosed(fileEntry.key.displayName),
              ),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerCloseFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _disconnectVaultWithConfirmation(
    BuildContext context,
    MapEntry<FileSource, KdbxOpenedFile> fileEntry,
    KdbxBloc kdbxBloc,
    int totalVaultsCount,
  ) async {
    final loc = context.loc;
    final appDataBloc = context.read<AppDataBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.vaultManagerDisconnectTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              loc.vaultManagerDisconnectMessage(fileEntry.key.displayName),
            ),
            const SizedBox(height: 16),
            KeyNestNotice(
              isInset: true,
              message: loc.vaultManagerDisconnectNotice,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.vaultManagerDisconnect),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isProcessing = true);
      try {
        if (KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ==
            fileEntry.value.kdbxFile) {
          KeyNestVaultScope.instance.setSelectedVault(kdbxBloc, null);
        }
        KeyNestVaultScope.instance.clearVaultFromAllTabs(fileEntry.key.uuid);
        KeyNestVaultScope.instance.clearVaultFromAllTabs(
          fileEntry.key.displayPath,
        );
        await DropboxSyncStateStore().clearVaultSyncState(fileEntry.key.uuid);
        await GoogleDriveSyncStateStore().clearVaultSyncState(
          fileEntry.key.uuid,
        );
        await kdbxBloc.quickUnlockStorage.removeVaultCredential(
          fileEntry.key.uuid,
        );
        await KeyNestKeyFileStore.instance.removeReference(fileEntry.key.uuid);
        await kdbxBloc.saveFile(fileEntry.value.kdbxFile);
        await kdbxBloc.close(fileEntry.value.kdbxFile);
        await appDataBloc.update((builder, data) {
          builder.previousFiles.removeWhere(
            (f) =>
                f.uuid == fileEntry.key.uuid ||
                f.isSameFileAs(fileEntry.value.openedFile),
          );
        });

        if (totalVaultsCount <= 1 && mounted) {
          final remainingPrevious =
              (await appDataBloc.store.load()).previousFiles;
          if (remainingPrevious.isNotEmpty) {
            Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
              LockedScreen.route(),
              (_) => false,
            );
          } else {
            Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
              SelectFileScreen.route(),
              (_) => false,
            );
          }
        } else if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                loc.vaultManagerDisconnected(fileEntry.key.displayName),
              ),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerDisconnectFailed(e),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isProcessing = false);
        }
      }
    }
  }

  // Folder Actions
  Future<void> _handleFolderAction(
    BuildContext context,
    _FolderAction action,
    KdbxGroup group,
    KdbxFile kdbxFile,
    KdbxBloc kdbxBloc,
  ) async {
    switch (action) {
      case _FolderAction.viewEntries:
        KeyNestVaultScope.instance.setSelectedVaultAndFolder(
          kdbxBloc,
          kdbxFile,
          group,
          targetTab: 0,
        );
        Navigator.of(context).pop(group);
        break;
      case _FolderAction.addSubfolder:
        await _promptCreateSubfolder(context, kdbxFile, group, kdbxBloc);
        break;
      case _FolderAction.rename:
        await _promptRenameFolder(context, kdbxFile, group, kdbxBloc);
        break;
      case _FolderAction.moveFolder:
        await _promptMoveFolder(context, kdbxFile, group, kdbxBloc);
        break;
      case _FolderAction.delete:
        await _promptDeleteFolder(context, kdbxFile, group, kdbxBloc);
        break;
      case _FolderAction.deletePermanently:
        await _promptPermanentlyDeleteFolder(
          context,
          kdbxFile,
          group,
          kdbxBloc,
        );
        break;
      case _FolderAction.restore:
        await _restoreFolderFromTrash(context, kdbxFile, group, kdbxBloc);
        break;
      case _FolderAction.emptyTrash:
        await _promptEmptyTrash(context, kdbxFile, group, kdbxBloc);
        break;
    }
  }

  Future<void> _promptCreateSubfolder(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup parentGroup,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final textController = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => KeyNestDisposeScope(
        disposables: [textController],
        child: AlertDialog(
          title: Text(loc.vaultManagerNewFolderTitle),
          content: TextField(
            controller: textController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: loc.vaultManagerFolderName,
              hintText: loc.vaultManagerFolderNameHint,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(null),
              child: Text(loc.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                final val = textController.text.trim();
                if (val.isNotEmpty) Navigator.of(ctx).pop(val);
              },
              child: Text(loc.commonCreate),
            ),
          ],
        ),
      ),
    );

    if (name != null && name.isNotEmpty && mounted) {
      setState(() => _isProcessing = true);
      try {
        kdbxFile.createGroup(parent: parentGroup, name: name);
        await kdbxBloc.saveFile(kdbxFile);
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerCreateFolderFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _promptRenameFolder(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup group,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final textController = TextEditingController(
      text: group.name.get() ?? 'Folder',
    );
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => KeyNestDisposeScope(
        disposables: [textController],
        child: AlertDialog(
          title: Text(loc.vaultManagerRenameFolder),
          content: TextField(
            controller: textController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: loc.vaultManagerFolderName,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(null),
              child: Text(loc.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                final val = textController.text.trim();
                if (val.isNotEmpty) Navigator.of(ctx).pop(val);
              },
              child: Text(loc.commonRename),
            ),
          ],
        ),
      ),
    );

    if (newName != null && newName.isNotEmpty && mounted) {
      setState(() => _isProcessing = true);
      try {
        group.name.set(newName);
        await kdbxBloc.saveFile(kdbxFile);
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerRenameFolderFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _promptMoveFolder(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup group,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    // List candidate parent groups in the SAME vault (excluding itself and its descendants)
    final root = kdbxFile.body.rootGroup;
    final allGroups = root.getAllGroups().where((g) {
      if (g.uuid == group.uuid) return false;
      // Exclude descendants
      KdbxGroup? p = g.parent;
      while (p != null) {
        if (p.uuid == group.uuid) return false;
        p = p.parent;
      }
      return true;
    }).toList();

    // Include rootGroup as candidate
    final candidates = [root, ...allGroups.where((g) => g.uuid != root.uuid)];

    final selectedTarget = await showDialog<KdbxGroup>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(loc.vaultManagerSelectDestinationFolder),
        children: candidates.map((target) {
          final isRoot = target == root;
          final title = isRoot
              ? loc.vaultManagerRootFolder(
                  KeyNestVaultScope.cleanVaultName(kdbxBloc, kdbxFile),
                )
              : (target.name.get() ?? loc.commonFolder);
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24),
            leading: Icon(
              isRoot ? KeyNestSymbols.homeRepairService : KeyNestSymbols.folder,
              size: 22,
            ),
            title: Text(title),
            onTap: () => Navigator.of(ctx).pop(target),
          );
        }).toList(),
      ),
    );

    if (selectedTarget != null && mounted) {
      setState(() => _isProcessing = true);
      try {
        kdbxFile.move(group, selectedTarget);
        await kdbxBloc.saveFile(kdbxFile);
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerMoveFolderFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _promptDeleteFolder(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup group,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.vaultManagerDeleteFolderTitle),
        content: Text(
          loc.vaultManagerDeleteFolderMessage(
            group.name.get() ?? loc.commonFolder,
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
            child: Text(loc.deleteAction),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isProcessing = true);
      try {
        final scope = KeyNestVaultScope.instance;
        final currentFolder = scope.getCurrentFolder(kdbxBloc);
        if (currentFolder != null &&
            (currentFolder == group ||
                group.getAllGroups().contains(currentFolder))) {
          scope.setCurrentFolder(group.parent ?? kdbxFile.body.rootGroup);
        }
        kdbxFile.deleteGroup(group);
        await kdbxBloc.saveFile(kdbxFile);
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerDeleteFolderFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _promptPermanentlyDeleteFolder(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup group,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final folderName = group.name.get() ?? loc.commonFolder;
    // The folder is in the trash, and so is everything in it.
    final entryCount = group.getAllEntries().length;
    final subfolderCount = group.getAllGroups().where((g) => g != group).length;

    final String contentMessage;
    if (entryCount > 0 && subfolderCount > 0) {
      contentMessage = loc.vaultManagerPurgeFolderWithBoth(
        folderName,
        entryCount,
        subfolderCount,
      );
    } else if (entryCount > 0) {
      contentMessage = loc.vaultManagerPurgeFolderWithEntries(
        folderName,
        entryCount,
      );
    } else if (subfolderCount > 0) {
      contentMessage = loc.vaultManagerPurgeFolderWithSubfolders(
        folderName,
        subfolderCount,
      );
    } else {
      contentMessage = loc.vaultManagerPurgeFolder(folderName);
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.vaultManagerPurgeFolderTitle),
        content: Text(contentMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.deletePermanentlyAction),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isProcessing = true);
      try {
        final scope = KeyNestVaultScope.instance;
        final currentFolder = scope.getCurrentFolder(kdbxBloc);
        if (currentFolder != null &&
            (currentFolder == group ||
                group.getAllGroups().contains(currentFolder))) {
          scope.setCurrentFolder(group.parent ?? kdbxFile.body.rootGroup);
        }

        kdbxFile.deletePermanently(group);
        await kdbxBloc.saveFile(kdbxFile);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            keyNestStatusSnackBar(loc.vaultManagerFolderPurged(folderName)),
          );
        }
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerPurgeFolderFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Future<void> _restoreFolderFromTrash(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup group,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    setState(() => _isProcessing = true);
    try {
      kdbxFile.move(group, kdbxFile.body.rootGroup);
      await kdbxBloc.saveFile(kdbxFile);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          keyNestStatusSnackBar(
            loc.vaultManagerFolderRestored(
              group.name.get() ?? loc.commonFolder,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        DialogUtils.showErrorDialog(
          context,
          loc.vaultManagerErrorTitle,
          loc.vaultManagerRestoreFolderFailed(e),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _promptEmptyTrash(
    BuildContext context,
    KdbxFile kdbxFile,
    KdbxGroup recycleBin,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.vaultManagerEmptyTrashTitle),
        content: Text(loc.vaultManagerEmptyTrashMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.vaultManagerEmptyTrash),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isProcessing = true);
      try {
        final scope = KeyNestVaultScope.instance;
        final currentFolder = scope.getCurrentFolder(kdbxBloc);
        if (currentFolder != null && currentFolder.isInRecycleBin()) {
          scope.setCurrentFolder(kdbxFile.body.rootGroup);
        }

        List<KdbxGroup>.from(
          recycleBin.groups,
        ).forEach(kdbxFile.deletePermanently);
        for (final e in List<KdbxEntry>.from(recycleBin.entries)) {
          kdbxFile.deletePermanently(e);
          KeyNestItemTypeHelper.invalidateCache(e);
        }

        await kdbxBloc.saveFile(kdbxFile);
        KeyNestVaultScope.instance.notifyScopeChanged();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            keyNestStatusSnackBar(loc.vaultManagerTrashEmptied),
          );
        }
      } catch (e) {
        if (mounted) {
          DialogUtils.showErrorDialog(
            context,
            loc.vaultManagerErrorTitle,
            loc.vaultManagerEmptyTrashFailed(e),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  // Vault Creation and Open Dialogs
  void _showAddVaultSheet(BuildContext context) {
    final loc = context.loc;
    KeyNestBottomSheet.show<void>(
      context: context,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KeyNestPanelHeader(
            title: loc.vaultManagerAddTitle,
            icon: KeyNestSymbols.inventory2,
          ),
          const SizedBox(height: 16),
          KeyNestFieldGroup(
            margin: EdgeInsets.zero,
            children: [
              KeyNestSettingsTile(
                icon: KeyNestSymbols.add,
                title: loc.vaultManagerCreateNew,
                subtitle: loc.vaultManagerCreateNewSubtitle,
                onTap: () {
                  Navigator.of(context).pop();
                  _showCreateVaultDialog(context, context.read<KdbxBloc>());
                },
              ),
              KeyNestSettingsTile(
                icon: KeyNestSymbols.folderOpen,
                title: loc.vaultManagerOpenExisting,
                subtitle: loc.vaultManagerOpenExistingSubtitle,
                onTap: () {
                  Navigator.of(context).pop();
                  _openExistingVault(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openExistingVault(BuildContext context) async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
      try {
        await FilePickerWritable().openFile((fileInfo, file) async {
          final bytes = await file.readAsBytes();
          if (bytes.isEmpty) {
            if (mounted) {
              DialogUtils.showSimpleAlertDialog(
                context,
                loc.vaultManagerEmptyFileTitle,
                loc.vaultManagerEmptyFileMessage(
                  fileInfo.fileName ?? loc.vaultManagerUnnamedFile,
                ),
                routeAppend: 'emptyFile',
              );
            }
            return;
          }
          if (!SelectFileScreen.isValidKdbxHeader(bytes)) {
            if (mounted) {
              DialogUtils.showSimpleAlertDialog(
                context,
                loc.vaultManagerInvalidFileTitle,
                loc.vaultManagerInvalidFileMessage(
                  fileInfo.fileName ?? loc.vaultManagerUnnamedFile,
                ),
                routeAppend: 'invalidKdbx',
              );
            }
            return;
          }

          // Check if already open by uri or file path
          final existing = kdbxBloc.openedFiles.values.firstWhereOrNull((of) {
            final fs = of.fileSource;
            if (fs is FileSourceLocal) {
              if (fs.filePickerInfo?.uri != null &&
                  fs.filePickerInfo?.uri == fileInfo.uri) {
                return true;
              }
              if (fs.displayPath == fileInfo.uri.toString() ||
                  fs.file.path == file.path) {
                return true;
              }
            }
            return false;
          });

          if (existing != null) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    loc.vaultManagerAlreadyOpen(
                      existing.fileSource.displayName,
                    ),
                  ),
                ),
              );
              Navigator.of(context).pop(existing.kdbxFile.body.rootGroup);
            }
            return;
          }

          final cleanName = fileInfo.fileName != null
              ? p.basenameWithoutExtension(fileInfo.fileName!)
              : 'vault';

          final source = FileSourceLocal(
            FileSourceLocal.localFile(file.path),
            databaseName: cleanName,
            uuid: AppDataBloc.createUuid(),
            filePickerIdentifier: fileInfo.toJsonString(),
            initialCachedContent: FileContent(bytes),
          );

          if (mounted) {
            await Navigator.of(context).push(CredentialsScreen.route(source));
          }
        });
      } catch (e) {
        _logger.warning('Failed to open mobile file picker: $e');
        if (mounted) {
          await Navigator.of(context).push(SelectFileScreen.route());
        }
      }
    } else {
      // Desktop / Web
      try {
        final typeGroup = XTypeGroup(
          label: loc.vaultManagerFileType,
          extensions: const ['kdbx'],
        );
        final file = await openFile(acceptedTypeGroups: [typeGroup]);
        if (file == null) return;

        final bytes = await file.readAsBytes();
        if (!SelectFileScreen.isValidKdbxHeader(bytes)) {
          if (mounted) {
            DialogUtils.showSimpleAlertDialog(
              context,
              loc.vaultManagerInvalidFileTitle,
              loc.vaultManagerInvalidSelectedFile,
              routeAppend: 'invalidKdbx',
            );
          }
          return;
        }

        final existing = kdbxBloc.openedFiles.values.firstWhereOrNull((of) {
          final fs = of.fileSource;
          return fs is FileSourceLocal && fs.file.path == file.path;
        });

        if (existing != null) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  loc.vaultManagerAlreadyOpen(existing.fileSource.displayName),
                ),
              ),
            );
            Navigator.of(context).pop(existing.kdbxFile.body.rootGroup);
          }
          return;
        }

        String? macOsBookmark;
        if (KeyNestPlatform.isMacOS) {
          macOsBookmark = await SecureBookmarks().bookmark(io.File(file.path));
        }

        final cleanName = p.basenameWithoutExtension(file.name);
        final source = FileSourceLocal(
          FileSourceLocal.localFile(file.path),
          databaseName: cleanName,
          uuid: AppDataBloc.createUuid(),
          macOsSecureBookmark: macOsBookmark,
          initialCachedContent: FileContent(bytes),
        );

        if (mounted) {
          await Navigator.of(context).push(CredentialsScreen.route(source));
        }
      } catch (e) {
        _logger.warning('Failed to open desktop file picker: $e');
        if (mounted) {
          await Navigator.of(context).push(SelectFileScreen.route());
        }
      }
    }
  }

  Future<void> _showCreateVaultDialog(
    BuildContext context,
    KdbxBloc kdbxBloc,
  ) async {
    final loc = context.loc;
    final defaultVaultName = kdbxBloc.openedFilesKdbx.isEmpty
        ? 'Vault'
        : 'Vault${kdbxBloc.openedFilesKdbx.length + 1}';
    final nameController = TextEditingController(text: defaultVaultName);
    final passwordController = TextEditingController();
    final confirmController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    bool useCustomPath = false;
    FileSource? customFileSource;
    String? customPathLabel;

    final biometricSupported = await kdbxBloc.quickUnlockStorage
        .supportsBiometricKeyStore();
    bool biometricEnabled = biometricSupported;
    final keyFileController = KeyNestKeyFileCreationController();

    // Comes back with everything still filled in when creating did not work.
    Future<bool> askAndCreate() async {
      final created = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            Future<void> pickLocation() async {
              final dbName = nameController.text.trim().isNotEmpty
                  ? nameController.text.trim()
                  : 'vault';
              final fileName = '$dbName.kdbx';
              try {
                if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
                  final fileInfo =
                      await FileSourceLocal.createFileInNewTempDirectory(
                        fileName,
                        (tempFile) async {
                          return await FilePickerWritable().openFileForCreate(
                            fileName: fileName,
                            writer: (file) async {
                              await file.writeAsBytes(const [0], flush: true);
                            },
                          );
                        },
                      );
                  if (fileInfo != null) {
                    setDialogState(() {
                      useCustomPath = true;
                      customFileSource = FileSourceLocal(
                        FileSourceLocal.localFile(
                          fileInfo.fileName ?? fileName,
                        ),
                        databaseName: dbName,
                        uuid: AppDataBloc.createUuid(),
                        filePickerIdentifier: fileInfo.toJsonString(),
                      );
                      customPathLabel =
                          fileInfo.fileName ?? fileInfo.uri.toString();
                    });
                  }
                } else if (!KeyNestPlatform.isWeb) {
                  final typeGroup = XTypeGroup(
                    label: loc.vaultManagerFileType,
                    extensions: const ['kdbx'],
                  );
                  final pathFile = await getSaveLocation(
                    suggestedName: fileName,
                    acceptedTypeGroups: [typeGroup],
                  );
                  if (pathFile != null) {
                    String? macOsBookmark;
                    if (KeyNestPlatform.isMacOS) {
                      macOsBookmark = await SecureBookmarks().bookmark(
                        io.File(pathFile.path),
                      );
                    }
                    setDialogState(() {
                      useCustomPath = true;
                      customFileSource = FileSourceLocal(
                        FileSourceLocal.localFile(pathFile.path),
                        databaseName: dbName,
                        uuid: AppDataBloc.createUuid(),
                        macOsSecureBookmark: macOsBookmark,
                      );
                      customPathLabel = pathFile.path;
                    });
                  }
                }
              } catch (e) {
                _logger.warning('Error choosing file location: $e');
              }
            }

            return AlertDialog(
              title: Text(loc.vaultManagerCreateTitle),
              content: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: KeyNestPlatform.isDesktopOrWeb
                      ? 520
                      : double.infinity,
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: loc.vaultManagerVaultName,
                            suffixText: '.kdbx',
                          ),
                          validator: (val) {
                            if (val == null || val.trim().isEmpty) {
                              return loc.vaultManagerVaultNameMissing;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        PasswordInputField(
                          controller: passwordController,
                          labelText: loc.inputMasterPasswordText,
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return loc.vaultManagerPasswordMissing;
                            }
                            if (val.length <
                                AppConstants.minMasterPasswordLength) {
                              return loc.masterPasswordTooShort;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        PasswordInputField(
                          controller: confirmController,
                          labelText: loc.vaultManagerConfirmPassword,
                          validator: (val) {
                            if (val != passwordController.text) {
                              return loc.vaultManagerPasswordMismatch;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        // Key File Creation Section
                        KeyNestInsetPanel(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(14),
                              child: KeyNestKeyFileCreationSection(
                                controller: keyFileController,
                                getVaultName: () => nameController.text,
                              ),
                            ),
                            if (biometricSupported)
                              KeyNestInsetFact(
                                icon: KeyNestSymbols.fingerprint,
                                value: loc.saveMasterPasswordBiometric,
                                detail: loc.vaultManagerBiometricDetail,
                                trailing: Switch.adaptive(
                                  value: biometricEnabled,
                                  onChanged: (val) {
                                    setDialogState(() {
                                      biometricEnabled = val;
                                    });
                                  },
                                ),
                              ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                KeyNestInsetFact(
                                  icon: KeyNestSymbols.folderSpecial,
                                  value: loc.vaultManagerSaveLocation,
                                  detail:
                                      useCustomPath && customPathLabel != null
                                      ? customPathLabel!
                                      : loc.vaultManagerAppStorageDefault,
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    0,
                                    12,
                                    10,
                                  ),
                                  child: OverflowBar(
                                    alignment: MainAxisAlignment.end,
                                    overflowAlignment: OverflowBarAlignment.end,
                                    spacing: 8,
                                    children: [
                                      if (useCustomPath)
                                        TextButton(
                                          child: Text(
                                            loc.vaultManagerResetLocation,
                                          ),
                                          onPressed: () {
                                            setDialogState(() {
                                              useCustomPath = false;
                                              customFileSource = null;
                                              customPathLabel = null;
                                            });
                                          },
                                        ),
                                      FilledButton.tonalIcon(
                                        style: keyNestRowButton(ctx),
                                        icon: const Icon(
                                          KeyNestSymbols.folderOpen,
                                          size: 18,
                                        ),
                                        label: Text(
                                          useCustomPath
                                              ? loc.vaultManagerChangeLocation
                                              : loc.vaultManagerCustomLocation,
                                        ),
                                        onPressed: pickLocation,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          loc.vaultManagerCreateFootnote,
                          style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                            color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(loc.cancel),
                ),
                ElevatedButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    final ok = await keyFileController.validateAndEnsureSaved(
                      context: ctx,
                      defaultBaseName: nameController.text,
                    );
                    if (!ok) {
                      return;
                    }
                    if (ctx.mounted) {
                      Navigator.of(ctx).pop(true);
                    }
                  },
                  child: Text(loc.vaultManagerCreate),
                ),
              ],
            );
          },
        ),
      );

      if (created != true || !mounted) {
        return true;
      }
      setState(() => _isProcessing = true);
      try {
        final cleanName = nameController.text.trim().replaceAll(
          RegExp(r'\.kdbx$', caseSensitive: false),
          '',
        );
        final createdFile = await kdbxBloc.createFile(
          password: passwordController.text,
          databaseName: cleanName,
          keyFileBytes: keyFileController.effectiveKeyFileBytes,
          openAfterCreate: true,
          customFileSource: useCustomPath ? customFileSource : null,
          addToQuickUnlock: biometricEnabled,
        );
        await keyFileController.saveReferenceForVault(createdFile.uuid);
        await KeyNestPreferencesService.setCompletedOnboarding(true);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            keyNestStatusSnackBar(
              loc.vaultManagerCreated('$cleanName.kdbx'),
            ),
          );
        }
        return true;
      } catch (e, stackTrace) {
        _logger.warning('Creating a vault failed', e, stackTrace);
        if (!mounted) {
          return true;
        }
        await DialogUtils.showErrorDialog(
          this.context,
          loc.vaultManagerCreationFailedTitle,
          e is FileExistsException
              ? loc.vaultManagerNameTaken
              : loc.vaultManagerCreationFailed(e),
        );
        return !mounted;
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }

    try {
      while (!await askAndCreate()) {}
    } finally {
      nameController.dispose();
      passwordController.clear();
      passwordController.dispose();
      confirmController.clear();
      confirmController.dispose();
      keyFileController.dispose();
    }
  }
}

enum _VaultAction {
  addRootFolder,
  syncVault,
  filterEntries,
  moveVault,
  closeVault,
  disconnectVault,
}

enum _FolderAction {
  viewEntries,
  addSubfolder,
  rename,
  moveFolder,
  delete,
  deletePermanently,
  restore,
  emptyTrash,
}
