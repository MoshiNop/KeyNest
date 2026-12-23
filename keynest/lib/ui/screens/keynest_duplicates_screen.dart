// ignore_for_file: always_put_control_body_on_new_line, implementation_imports
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/duplicate_detector.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class KeyNestDuplicatesScreen extends StatefulWidget {
  const KeyNestDuplicatesScreen({super.key});

  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/duplicates'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (context) => const KeyNestDuplicatesScreen(),
      );
    }
    return MaterialPageRoute(
      settings: const RouteSettings(name: '/duplicates'),
      builder: (context) => const KeyNestDuplicatesScreen(),
    );
  }

  @override
  State<KeyNestDuplicatesScreen> createState() =>
      _KeyNestDuplicatesScreenState();
}

class _KeyNestDuplicatesScreenState extends State<KeyNestDuplicatesScreen> {
  bool _isLoading = false;
  bool _isScanning = false;
  double _scanProgress = 0.0;
  List<DuplicateCluster> _clusters = const [];
  KdbxFile? _scannedFile;
  int _scanSessionId = 0;
  final Set<KdbxUuid> _selectedDuplicateUuids = <KdbxUuid>{};
  KdbxFile? _selectedVaultFile;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isNotEmpty) {
      final defaultVault =
          KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
          openedFiles.first;
      final targetFile =
          (_selectedVaultFile != null &&
              openedFiles.contains(_selectedVaultFile))
          ? _selectedVaultFile!
          : defaultVault;
      if (_scannedFile != targetFile && !_isScanning) {
        _selectedDuplicateUuids.clear();
        _startScan(targetFile);
      }
    }
  }

  Future<void> _startScan(KdbxFile file) async {
    final currentSession = ++_scanSessionId;
    setState(() {
      _isScanning = true;
      _scanProgress = 0.0;
      _scannedFile = file;
    });

    try {
      final clusters =
          await KeyNestDuplicateDetector.findDuplicatesInVaultAsync(
            file,
            onProgress: (progress) {
              if (mounted && _scanSessionId == currentSession) {
                setState(() {
                  _scanProgress = progress;
                });
              }
            },
          );
      if (mounted && _scanSessionId == currentSession) {
        setState(() {
          _clusters = clusters;
          _isScanning = false;
          _scanProgress = 1.0;
        });
      }
    } catch (e) {
      if (mounted && _scanSessionId == currentSession) {
        setState(() {
          _isScanning = false;
        });
        _showSnack('Scan failed: $e', isError: true);
      }
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        keyNestStatusSnackBar(
          message,
          isError: isError,
          duration: const Duration(milliseconds: 2000),
        ),
      );
  }

  Future<void> _deleteDuplicate(KdbxEntry entry, KdbxFile file) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final confirmed = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: 'Delete Duplicate?',
        content: 'Move "${entry.label ?? 'Item'}" to the Recycle Bin?',
        positiveButtonText: 'Move to Trash',
        destructive: true,
      ),
    );
    if (!confirmed || !mounted) return;

    setState(() => _isLoading = true);
    try {
      file.deleteEntry(entry);
      await kdbxBloc.saveFile(file);
      _selectedDuplicateUuids.remove(entry.uuid);
      if (mounted) {
        _showSnack('Moved duplicate to Trash');
        await _startScan(file);
      }
    } catch (e) {
      if (mounted) {
        _showSnack('Failed to delete duplicate: $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteDuplicatesBatch(
    List<KdbxEntry> entriesToDelete,
    KdbxFile file, {
    String? title,
  }) async {
    if (entriesToDelete.isEmpty) return;

    final kdbxBloc = context.read<KdbxBloc>();
    final count = entriesToDelete.length;
    final confirmed = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: title ?? 'Delete $count Duplicate${count > 1 ? 's' : ''}?',
        content:
            'Move $count selected duplicate item${count > 1 ? 's' : ''} to the Recycle Bin?\n\n'
            'Primary credentials will remain completely safe and untouched.',
        positiveButtonText: 'Delete Duplicates',
        destructive: true,
      ),
    );
    if (!confirmed || !mounted) return;

    setState(() => _isLoading = true);
    try {
      for (final entry in entriesToDelete) {
        file.deleteEntry(entry);
        _selectedDuplicateUuids.remove(entry.uuid);
      }
      await kdbxBloc.saveFile(file);
      if (mounted) {
        _showSnack('Moved $count duplicate${count > 1 ? 's' : ''} to Trash');
        await _startScan(file);
      }
    } catch (e) {
      if (mounted) {
        _showSnack('Failed to delete duplicates: $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _mergeDuplicate(
    KdbxEntry primary,
    KdbxEntry duplicate,
    KdbxFile file,
  ) async {
    final kdbxBloc = context.read<KdbxBloc>();
    final confirmed = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: 'Merge Items?',
        content:
            'Merge "${duplicate.label ?? 'Duplicate'}" into "${primary.label ?? 'Primary'}". '
            'Unique notes and custom fields will be copied to the primary item, and the duplicate will be moved to Trash.',
        positiveButtonText: 'Merge Items',
      ),
    );
    if (!confirmed || !mounted) return;

    setState(() => _isLoading = true);
    try {
      // Archive primary's state before merging
      primary.history.add(
        primary.cloneInto(
          primary.parent ?? file.body.rootGroup,
          toHistoryEntry: true,
        ),
      );

      // Copy any non-empty fields from duplicate that are empty in primary;
      // capture any conflicting alternate values so they are not lost.
      final conflictingFields = <String>[];
      for (final s in duplicate.stringEntries) {
        final existingVal = primary.getString(s.key)?.getText()?.trim() ?? '';
        final dupVal = s.value?.getText()?.trim() ?? '';
        if (existingVal.isEmpty && dupVal.isNotEmpty) {
          primary.setString(s.key, s.value);
        } else if (existingVal.isNotEmpty &&
            dupVal.isNotEmpty &&
            existingVal != dupVal &&
            s.key.key != 'Notes' &&
            s.key.key != KdbxKeyCommon.PASSWORD.key) {
          conflictingFields.add('${s.key.key}: $dupVal');
        }
      }

      // Merge notes
      final primaryNotes =
          primary.getString(KdbxKey('Notes'))?.getText()?.trim() ?? '';
      final dupNotes =
          duplicate.getString(KdbxKey('Notes'))?.getText()?.trim() ?? '';
      String combinedNotes = primaryNotes;
      if (dupNotes.isNotEmpty && !primaryNotes.contains(dupNotes)) {
        combinedNotes = combinedNotes.isEmpty
            ? dupNotes
            : '$combinedNotes\n\n[Merged Notes]:\n$dupNotes';
      }
      if (conflictingFields.isNotEmpty) {
        final conflictBlock =
            '[Merged Alternative Values from Duplicate]:\n${conflictingFields.join('\n')}';
        combinedNotes = combinedNotes.isEmpty
            ? conflictBlock
            : '$combinedNotes\n\n$conflictBlock';
      }
      if (combinedNotes != primaryNotes) {
        primary.setString(KdbxKey('Notes'), PlainValue(combinedNotes));
      }

      // Preserve binary attachments from duplicate
      for (final binEntry in duplicate.binaryEntries) {
        if (primary.getBinary(binEntry.key) == null) {
          primary.file.ctx.addBinary(binEntry.value);
          primary.createBinary(
            isProtected: binEntry.value.isProtected,
            name: binEntry.key.key,
            bytes: binEntry.value.value,
          );
        }
      }

      // Move duplicate to Trash
      file.deleteEntry(duplicate);
      _selectedDuplicateUuids.remove(duplicate.uuid);

      await kdbxBloc.saveFile(file);
      if (mounted) {
        _showSnack('Merged successfully!');
        await _startScan(file);
      }
    } catch (e) {
      if (mounted) {
        _showSnack('Failed to merge: $e', isError: true);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;

    if (openedFiles.isEmpty) {
      return Scaffold(
        backgroundColor: isDark
            ? KeyNestPalette.bgDark
            : KeyNestPalette.bgLight,
        appBar: AppBar(title: const Text('Find Duplicates')),
        body: const Center(
          child: Text('No active vault open.'),
        ),
      );
    }

    final defaultVault =
        KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
        openedFiles.first;
    final activeFile =
        (_selectedVaultFile != null && openedFiles.contains(_selectedVaultFile))
        ? _selectedVaultFile!
        : defaultVault;

    // Trigger initial scan if vault changed externally
    if (_scannedFile != activeFile && !_isScanning) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scannedFile != activeFile && !_isScanning) {
          _selectedDuplicateUuids.clear();
          _startScan(activeFile);
        }
      });
    }

    final clusters = _clusters;
    final dangerText = OutlinedButton.styleFrom(
      foregroundColor: theme.colorScheme.error,
    );

    // Collect all duplicates across all clusters
    final allDuplicates = <KdbxEntry>[];
    for (final c in clusters) {
      allDuplicates.addAll(c.duplicates);
    }

    final allDuplicateUuids = allDuplicates.map((e) => e.uuid).toSet();
    final isAllSelected =
        allDuplicates.isNotEmpty &&
        allDuplicateUuids.every(_selectedDuplicateUuids.contains);

    // Filter selected entries that currently exist
    final selectedEntries = allDuplicates
        .where((e) => _selectedDuplicateUuids.contains(e.uuid))
        .toList();

    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: openedFiles.length <= 1
            ? const Text('Find Duplicates')
            : DropdownButtonHideUnderline(
                // As wide as its text, but no wider than the bar leaves it.
                child: IntrinsicWidth(
                  child: DropdownButton<KdbxFile>(
                    isExpanded: true,
                    value: activeFile,
                    dropdownColor: theme.popupMenuTheme.color,
                    borderRadius: BorderRadius.circular(
                      KeyNestTokens.radiusCompact,
                    ),
                    icon: const Icon(KeyNestSymbols.expandMore, size: 20),
                    items: openedFiles.map((file) {
                      final name = file.body.meta.databaseName.get()?.trim();
                      final displayName = (name != null && name.isNotEmpty)
                          ? name
                          : 'Vault ${openedFiles.indexOf(file) + 1}';
                      return DropdownMenuItem<KdbxFile>(
                        value: file,
                        child: Text(
                          displayName,
                          overflow: TextOverflow.ellipsis,
                          style: theme.appBarTheme.titleTextStyle,
                        ),
                      );
                    }).toList(),
                    onChanged: (file) {
                      if (file != null && file != _selectedVaultFile) {
                        setState(() {
                          _selectedVaultFile = file;
                          _selectedDuplicateUuids.clear();
                        });
                        _startScan(file);
                      }
                    },
                  ),
                ),
              ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          if (allDuplicates.isNotEmpty) ...[
            TextButton.icon(
              icon: Icon(
                isAllSelected
                    ? KeyNestSymbols.deselect
                    : KeyNestSymbols.selectAll,
                size: 18,
              ),
              label: Text(isAllSelected ? 'Deselect All' : 'Select All'),
              onPressed: () {
                setState(() {
                  if (isAllSelected) {
                    _selectedDuplicateUuids.clear();
                  } else {
                    _selectedDuplicateUuids.addAll(allDuplicateUuids);
                  }
                });
              },
            ),
            IconButton(
              icon: const Icon(KeyNestSymbols.deleteSweep),
              tooltip: 'Delete All Duplicates',
              onPressed: () => _deleteDuplicatesBatch(
                allDuplicates,
                activeFile,
                title: 'Delete All ${allDuplicates.length} Duplicates?',
              ),
            ),
          ],
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      bottomNavigationBar: selectedEntries.isNotEmpty
          ? Container(
              padding: EdgeInsets.fromLTRB(
                16,
                12,
                16,
                MediaQuery.of(context).padding.bottom + 12,
              ),
              decoration: BoxDecoration(
                color: KeyNestTokens.segment(isDark),
                border: Border(
                  top: BorderSide(color: KeyNestTokens.hairline(isDark)),
                ),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '${selectedEntries.length} selected',
                    style: theme.textTheme.titleSmall,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton(
                        onPressed: () =>
                            setState(_selectedDuplicateUuids.clear),
                        child: const Text('Clear'),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: FilledButton.icon(
                          style: keyNestDangerButton,
                          icon: const Icon(KeyNestSymbols.delete, size: 18),
                          label: Text(
                            'Delete Selected (${selectedEntries.length})',
                          ),
                          onPressed: () => _deleteDuplicatesBatch(
                            selectedEntries,
                            activeFile,
                            title:
                                'Delete ${selectedEntries.length} Selected Duplicates?',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          : null,
      body: _isLoading
          ? Center(
              child: KeyNestLoader(),
            )
          : _isScanning && _clusters.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const KeyNestLoader(),
                  const SizedBox(height: 20),
                  Text(
                    _scanProgress > 0
                        ? 'Scanning vault for duplicates (${(_scanProgress * 100).toInt()}%)...'
                        : 'Scanning vault for duplicates...',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                ],
              ),
            )
          : _clusters.isEmpty
          ? _buildEmptyState(context, isDark)
          : Column(
              children: [
                if (_isScanning)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                    child: LinearProgressIndicator(
                      value: _scanProgress > 0 ? _scanProgress : null,
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(6, 0, 6, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${clusters.length} Duplicate Group${clusters.length > 1 ? 's' : ''} (${allDuplicates.length} Total Duplicates)',
                              style: theme.textTheme.titleLarge,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Select duplicates to remove them in batch or delete all duplicates at once while preserving primary entries.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: KeyNestTokens.textSecondaryFor(isDark),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                OutlinedButton.icon(
                                  style: dangerText,
                                  icon: const Icon(
                                    KeyNestSymbols.deleteSweep,
                                    size: 18,
                                  ),
                                  label: Text(
                                    'Delete All Duplicates (${allDuplicates.length})',
                                  ),
                                  onPressed: () => _deleteDuplicatesBatch(
                                    allDuplicates,
                                    activeFile,
                                    title:
                                        'Delete All ${allDuplicates.length} Duplicates?',
                                  ),
                                ),
                                if (selectedEntries.isNotEmpty)
                                  OutlinedButton.icon(
                                    style: dangerText,
                                    icon: const Icon(
                                      KeyNestSymbols.delete,
                                      size: 18,
                                    ),
                                    label: Text(
                                      'Delete Selected (${selectedEntries.length})',
                                    ),
                                    onPressed: () => _deleteDuplicatesBatch(
                                      selectedEntries,
                                      activeFile,
                                      title:
                                          'Delete ${selectedEntries.length} Selected Duplicates?',
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Clusters list
                      ...clusters.map((cluster) {
                        return _buildClusterCard(
                          context: context,
                          cluster: cluster,
                          file: activeFile,
                          isDark: isDark,
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isDark) {
    return const KeyNestPlaceholder(
      icon: KeyNestSymbols.checkCircle,
      hue: KeyNestHue.green,
      shape: KeyNestShape.clover,
      title: 'No Duplicates Found',
      message: 'Every entry in this vault has its own login and website.',
    );
  }

  Widget _buildClusterCard({
    required BuildContext context,
    required DuplicateCluster cluster,
    required KdbxFile file,
    required bool isDark,
  }) {
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    return KeyNestFieldGroup(
      margin: const EdgeInsets.only(bottom: 16),
      children: [
        // What the entries have in common
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                child: Icon(
                  KeyNestSymbols.copyAll,
                  size: 20,
                  color: KeyNestTokens.warningColorFor(isDark),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cluster.reason,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: KeyNestTokens.warningColorFor(isDark),
                      ),
                    ),
                    Text(
                      '${cluster.duplicates.length + 1} items',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondary,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: theme.colorScheme.error,
                ),
                child: const Text('Delete Group'),
                onPressed: () => _deleteDuplicatesBatch(
                  cluster.duplicates,
                  file,
                  title:
                      'Delete ${cluster.duplicates.length} Duplicates in Group?',
                ),
              ),
            ],
          ),
        ),

        // Primary Entry (Protected from deletion)
        _DuplicateRow(
          leading: Icon(
            KeyNestSymbols.starFilled,
            color: theme.colorScheme.primary,
            size: 20,
          ),
          entry: cluster.primaryEntry,
          remark: 'Primary (Kept)',
          actions: [
            KeyNestRowAction(
              icon: KeyNestSymbols.openInNew,
              size: _actionSize,
              tooltip: 'View Primary Item',
              onPressed: () async {
                await Navigator.of(context).push(
                  EntryDetailsScreen.route(entry: cluster.primaryEntry),
                );
                // It may have been edited or deleted meanwhile.
                final file = _scannedFile;
                if (mounted && file != null) {
                  await _startScan(file);
                }
              },
            ),
          ],
        ),
        for (final dup in cluster.duplicates)
          _DuplicateRow(
            isSelected: _selectedDuplicateUuids.contains(dup.uuid),
            onTap: () => setState(() {
              if (!_selectedDuplicateUuids.remove(dup.uuid)) {
                _selectedDuplicateUuids.add(dup.uuid);
              }
            }),
            leading: Checkbox(
              value: _selectedDuplicateUuids.contains(dup.uuid),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              onChanged: (checked) {
                setState(() {
                  if (checked == true) {
                    _selectedDuplicateUuids.add(dup.uuid);
                  } else {
                    _selectedDuplicateUuids.remove(dup.uuid);
                  }
                });
              },
            ),
            entry: dup,
            actions: [
              KeyNestRowAction(
                icon: KeyNestSymbols.mergeType,
                size: _actionSize,
                tooltip: 'Merge into Primary',
                onPressed: () =>
                    _mergeDuplicate(cluster.primaryEntry, dup, file),
              ),
              KeyNestRowAction(
                icon: KeyNestSymbols.delete,
                size: _actionSize,
                tooltip: 'Delete Duplicate',
                onPressed: () => _deleteDuplicate(dup, file),
              ),
            ],
          ),
      ],
    );
  }

  static double get _actionSize =>
      KeyNestPlatform.isDesktopOrWeb ? 32 : KeyNestTokens.minTouchTarget;
}

/// One entry of a duplicate group.
class _DuplicateRow extends StatelessWidget {
  const _DuplicateRow({
    required this.leading,
    required this.entry,
    required this.actions,
    this.remark,
    this.isSelected = false,
    this.onTap,
  });

  final Widget leading;
  final KdbxEntry entry;
  final List<Widget> actions;
  final String? remark;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
    return Material(
      color: isSelected ? KeyNestTokens.selection(isDark) : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                height: 40,
                child: OverflowBox(
                  maxWidth: 40,
                  child: Center(child: leading),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          entry.label ?? 'Untitled',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall,
                        ),
                        if (remark != null)
                          Text(
                            remark!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.primary,
                            ),
                          ),
                      ],
                    ),
                    if (user.isNotEmpty)
                      Text(
                        user,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isSelected
                              ? KeyNestTokens.onSelection(isDark)
                              : KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                  ],
                ),
              ),
              ...actions,
            ],
          ),
        ),
      ),
    );
  }
}
