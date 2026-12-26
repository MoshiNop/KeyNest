// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx/file_source_cloud_storage.dart';
import 'package:keynest/bloc/kdbx/file_source_ui.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_provider.dart';
import 'package:keynest/cloud_storage/google_drive/google_drive_provider.dart';
import 'package:keynest/cloud_storage/keynest_cloud_sync_manager.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_cloud_vault_browser_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class KeyNestCloudManagementScreen extends StatefulWidget {
  const KeyNestCloudManagementScreen({
    super.key,
    required this.provider,
  });

  final CloudStorageProvider provider;

  static Route<void> route(CloudStorageProvider provider) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: RouteSettings(name: '/cloud/manage/${provider.id}'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (_) => KeyNestCloudManagementScreen(provider: provider),
      );
    }
    return MaterialPageRoute<void>(
      settings: RouteSettings(name: '/cloud/manage/${provider.id}'),
      builder: (_) => KeyNestCloudManagementScreen(provider: provider),
    );
  }

  @override
  State<KeyNestCloudManagementScreen> createState() =>
      _KeyNestCloudManagementScreenState();
}

class _KeyNestCloudManagementScreenState
    extends State<KeyNestCloudManagementScreen> {
  final KeyNestCloudSyncManager _syncManager = KeyNestCloudSyncManager.instance;
  bool _isSyncing = false;
  String? _syncSummaryMessage;
  KeyNestSemanticTone _syncSummaryTone = KeyNestSemanticTone.neutral;

  @override
  void initState() {
    super.initState();
    _syncManager.load().then((_) {
      if (mounted) {
        setState(() {});
      }
    });
    if (!widget.provider.isAuthenticated) {
      widget.provider.loadSavedAuth().then((_) {
        if (mounted) {
          setState(() {});
        }
      });
    }
  }

  String? get _accountEmail {
    if (widget.provider is GoogleDriveProvider) {
      return (widget.provider as GoogleDriveProvider).connectedAccountEmail;
    } else if (widget.provider is DropboxProvider) {
      return (widget.provider as DropboxProvider).connectedAccountEmail;
    }
    return null;
  }

  String? get _displayName {
    if (widget.provider is GoogleDriveProvider) {
      return (widget.provider as GoogleDriveProvider).connectedDisplayName;
    } else if (widget.provider is DropboxProvider) {
      return (widget.provider as DropboxProvider).connectedDisplayName;
    }
    return null;
  }

  Future<void> _disconnect() async {
    final loc = context.loc;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.cloudManagementDisconnectTitle),
        content: Text(
          loc.cloudManagementDisconnectMessage(widget.provider.displayName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(loc.cancel),
          ),
          FilledButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(loc.cloudManagementDisconnect),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      await widget.provider.logout();
      if (mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> _handleSyncSelected() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFiles.entries.toList();

    if (openedFiles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.cloudManagementNothingToSync),
        ),
      );
      return;
    }

    setState(() {
      _isSyncing = true;
      _syncSummaryMessage = null;
    });

    try {
      final results = await _syncManager.syncSelectedVaults(
        provider: widget.provider,
        openedFiles: openedFiles,
        kdbxBloc: kdbxBloc,
      );

      final successCount = results.where((r) => r.isSuccess).length;
      final failCount = results.length - successCount;

      if (mounted) {
        setState(() {
          _isSyncing = false;
          if (results.isEmpty) {
            _syncSummaryTone = KeyNestSemanticTone.neutral;
            _syncSummaryMessage = loc.cloudManagementNoneChecked;
          } else if (failCount == 0) {
            _syncSummaryTone = KeyNestSemanticTone.success;
            _syncSummaryMessage = loc.cloudManagementSynced(successCount);
          } else {
            _syncSummaryTone = KeyNestSemanticTone.error;
            _syncSummaryMessage = loc.cloudManagementSyncedWithErrors(
              successCount,
              failCount,
            );
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSyncing = false;
          _syncSummaryTone = KeyNestSemanticTone.error;
          _syncSummaryMessage = loc.cloudManagementSyncError(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFiles.entries.toList();

    final Color brandColor;
    if (widget.provider is GoogleDriveProvider) {
      brandColor = KeyNestTokens.googleDrive;
    } else if (widget.provider is DropboxProvider) {
      brandColor = KeyNestTokens.dropbox;
    } else {
      brandColor = theme.colorScheme.primary;
    }

    final email = _accountEmail;
    final displayName = _displayName;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.cloudManagementTitle(widget.provider.displayName)),
        actions: [
          IconButton(
            tooltip: loc.cloudManagementBrowse,
            icon: const Icon(KeyNestSymbols.cloudDownload),
            onPressed: () {
              Navigator.of(context).push(
                KeyNestCloudVaultBrowserScreen.route(widget.provider),
              );
            },
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _syncManager,
        builder: (context, _) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              keyNestPageInset,
              8,
              keyNestPageInset,
              24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                KeyNestFieldGroup(
                  margin: EdgeInsets.zero,
                  children: [
                    KeyNestSettingsTile(
                      icon: widget.provider.displayIcon.iconData.widget(
                        color: brandColor,
                        size: 20,
                      ),
                      iconColor: brandColor,
                      title: widget.provider.displayName,
                      titleWidget: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 2,
                        children: [
                          Text(
                            widget.provider.displayName,
                            style: theme.textTheme.titleMedium,
                          ),
                          KeyNestStatusLine(
                            loc.cloudManagementConnected,
                            icon: KeyNestSymbols.checkCircleFilled,
                            tone: KeyNestSemanticTone.success,
                          ),
                        ],
                      ),
                      subtitle: [
                        if (email != null && email.isNotEmpty)
                          displayName != null && displayName.isNotEmpty
                              ? '$displayName ($email)'
                              : email,
                        loc.cloudManagementFolder('KeyNest'),
                      ].join('\n'),
                    ),
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.cloudDownload,
                      title: loc.cloudManagementBrowse,
                      onTap: () {
                        Navigator.of(context).push(
                          KeyNestCloudVaultBrowserScreen.route(
                            widget.provider,
                          ),
                        );
                      },
                    ),
                    KeyNestSettingsTile(
                      icon: KeyNestSymbols.linkOff,
                      title: loc.cloudManagementDisconnect,
                      isDestructive: true,
                      trailing: const SizedBox.shrink(),
                      onTap: _disconnect,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                KeyNestGroupTitle(loc.cloudManagementPerVaultTitle),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                  child: Text(
                    loc.cloudManagementPerVaultMessage(
                      widget.provider.displayName,
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                ),
                if (openedFiles.isEmpty)
                  KeyNestFieldGroup(
                    margin: EdgeInsets.zero,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: KeyNestPlaceholder(
                          icon: KeyNestSymbols.lockClock,
                          title: loc.cloudManagementEmptyTitle,
                          message: loc.cloudManagementEmptyMessage,
                        ),
                      ),
                    ],
                  )
                else
                  KeyNestFieldGroup(
                    margin: EdgeInsets.zero,
                    children: [
                      for (final MapEntry(key: source, value: openedFile)
                          in openedFiles)
                        _buildVaultRow(
                          context: context,
                          source: source,
                          openedFile: openedFile,
                          isDark: isDark,
                        ),
                    ],
                  ),
                if (_syncSummaryMessage case final message?) ...[
                  const SizedBox(height: 12),
                  KeyNestNotice(
                    message: message,
                    icon: _syncSummaryTone == KeyNestSemanticTone.success
                        ? KeyNestSymbols.checkCircleFilled
                        : null,
                    tone: _syncSummaryTone,
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  icon: _isSyncing
                      ? const KeyNestLoader(size: 22)
                      : const Icon(KeyNestSymbols.sync, size: 18),
                  label: Text(
                    _isSyncing
                        ? loc.cloudManagementSyncing
                        : loc.cloudManagementSyncSelected,
                  ),
                  onPressed: _isSyncing ? null : _handleSyncSelected,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildVaultRow({
    required BuildContext context,
    required FileSource source,
    required KdbxOpenedFile openedFile,
    required bool isDark,
  }) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isNativeCloud =
        source is FileSourceCloudStorage &&
        source.provider.id == widget.provider.id;
    final isSelected = _syncManager.isVaultSyncEnabled(
      widget.provider.id,
      source.uuid,
      isNativeCloudVault: isNativeCloud,
    );
    final syncInfo = _syncManager.getVaultSyncInfo(
      widget.provider.id,
      source.uuid,
    );
    final isSyncing = syncInfo.status == KeyNestSyncStatus.syncing;

    final status = switch (syncInfo.status) {
      KeyNestSyncStatus.syncing => KeyNestStatusLine(
        loc.cloudManagementSyncing,
      ),
      KeyNestSyncStatus.success => KeyNestStatusLine(
        syncInfo.lastSyncTime != null
            ? loc.cloudManagementSyncedAt(
                DateFormat('MMM d, h:mm a').format(syncInfo.lastSyncTime!),
              )
            : loc.cloudManagementSyncedStatus,
        icon: KeyNestSymbols.checkCircleFilled,
        tone: KeyNestSemanticTone.success,
      ),
      KeyNestSyncStatus.conflict => KeyNestStatusLine(
        loc.cloudManagementConflict,
        icon: KeyNestSymbols.warning,
        tone: KeyNestSemanticTone.warning,
      ),
      KeyNestSyncStatus.error => KeyNestStatusLine(
        loc.cloudManagementSyncFailed,
        icon: KeyNestSymbols.error,
        tone: KeyNestSemanticTone.error,
      ),
      _ => KeyNestStatusLine(
        isSelected
            ? loc.cloudManagementConfigured
            : loc.cloudManagementSyncDisabled,
      ),
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 8, 8, 8),
      child: Row(
        children: [
          Checkbox(
            value: isSelected,
            onChanged: (val) {
              _syncManager.setVaultSyncEnabled(
                widget.provider.id,
                source.uuid,
                val == true,
              );
            },
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        source.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    if (isNativeCloud) ...[
                      const SizedBox(width: 8),
                      Text(
                        loc.cloudManagementCloudVault,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                status,
              ],
            ),
          ),
          if (isSyncing)
            const SizedBox.square(
              dimension: 48,
              child: Center(child: KeyNestLoader(size: 28)),
            )
          else
            IconButton(
              tooltip: loc.cloudManagementSyncNow,
              icon: const Icon(KeyNestSymbols.sync, size: 20),
              onPressed: isSelected && !_isSyncing
                  ? () async {
                      final kdbxBloc = context.read<KdbxBloc>();
                      final res = await _syncManager.syncVault(
                        provider: widget.provider,
                        source: source,
                        openedFile: openedFile,
                        kdbxBloc: kdbxBloc,
                      );
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              res.message ?? loc.cloudManagementSynchronized,
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      }
                    }
                  : null,
            ),
        ],
      ),
    );
  }
}
